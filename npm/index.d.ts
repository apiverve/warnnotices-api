declare module '@apiverve/warnnotices' {
  export interface warnnoticesOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface warnnoticesResponse {
    status: string;
    error: string | null;
    data: WARNNoticesData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface WARNNoticesData {
      count:          number | null;
      totalMatches:   number | null;
      from:           Date | null;
      to:             Date | null;
      statesSearched: (null | string)[];
      notices:        Notice[];
  }
  
  interface Notice {
      company:             null | string;
      state:               null | string;
      city:                null | string;
      noticeDate:          Date | null;
      noticeDatePrecision: null | string;
      effectiveDate:       Date | null;
      type:                null | string;
      typeDetail:          null | string;
      employeesAffected:   number | null;
      address:             null | string;
      county:              null | string;
      zip:                 null | string;
  }

  export default class warnnoticesWrapper {
    constructor(options: warnnoticesOptions);

    execute(callback: (error: any, data: warnnoticesResponse | null) => void): Promise<warnnoticesResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: warnnoticesResponse | null) => void): Promise<warnnoticesResponse>;
    execute(query?: Record<string, any>): Promise<warnnoticesResponse>;
  }
}
