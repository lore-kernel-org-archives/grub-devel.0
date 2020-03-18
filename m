Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jEh0P-00009D-OO
	for mharc-grub-devel@gnu.org; Wed, 18 Mar 2020 18:17:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33220)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <simon.hardy@itdev.co.uk>) id 1jEh0M-0008WA-Tm
 for grub-devel@gnu.org; Wed, 18 Mar 2020 18:17:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <simon.hardy@itdev.co.uk>) id 1jEh0K-0008AV-RH
 for grub-devel@gnu.org; Wed, 18 Mar 2020 18:17:38 -0400
Received: from mail-eopbgr70057.outbound.protection.outlook.com
 ([40.107.7.57]:40968 helo=EUR04-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <simon.hardy@itdev.co.uk>)
 id 1jEh0K-0007zt-1n
 for grub-devel@gnu.org; Wed, 18 Mar 2020 18:17:36 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=bI6ET/0HJssAiH4uEkRfVJQjuU2t8uwjtDLW8/4IKyvV7hvYUqqg5ZkxK12EMRVm4E34wuaC/6SBw2ijIQjzAnZbeE9CyGh4LMGCAVBovIVgtTdjM4a6dgSGaAsANQ7CF36zlgv65TYo00fHra/Kk1RafQ4KXIPJ6a/Gj6dXgYvu/4yx3/iiECKcHKK+NNXivHLKpqo79SS1X6EKLjo1QRKP13AFMcnHs8TwESC4sUYEpd5oZv3N0Fh4FpIHtLJf9/G46izALkbskjKctTGdOmRm2rtARyTRTnxDz2DVTvBPGqHWGMRWUIWtxHxMksZvxDIbDFiC8+WTiiwu7RUNzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+CVMEfpA6gaWOFyI/BefOuoqVqcD+6rM1iKRqCIOJCk=;
 b=aLR+oWyIZ42+D+Tus6aZLTLwQ1dDQe2xGY75CPX9gGNuTjbe7JxapfX7LrbHRQMDgetKD2un/lmoganF4+Dxmt8GpKNSSZzyf3KwSG25yVO74tV+mLK5RSH6n2C43pp+7qTLbQIVLmYcviky3R5UTtilFELVF4NyqPpHNDSNySe/4NNHQbIFas9A2CWDNK80pWGbpHkkH92c3Xkl/+eEpgg9ntHXf6aW3wrzRfZnlgKBjhmzR0Ult5/DTCRka4/4TOXavVaLxs/F8YU4/RhQt03WvzQYeKAL2MV6rK1XJYtYtoMQ6gaO2NhGIKydWkbvi4v3Fg2E+uLsMYA/JmXCww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=itdev.co.uk; dmarc=pass action=none header.from=itdev.co.uk;
 dkim=pass header.d=itdev.co.uk; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=itdevltd.onmicrosoft.com; s=selector2-itdevltd-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+CVMEfpA6gaWOFyI/BefOuoqVqcD+6rM1iKRqCIOJCk=;
 b=cyufJtx/WS9vbLP7l7sK7ApduNh9xoO8u2BHON8zmCZCqwmGulOyUW2yxqZRaA/BsvHMNFDgX/O5aqZoUIxk+lixlnw0mQXV9+FMAH20yxsaeArosFJ8OJk0dHR5KvajV2HOfUgWP/tbkjRgIMn0bBXRMv3/O4Rk0ubW1VTFzSg=
Authentication-Results: spf=none (sender IP is )
 smtp.mailfrom=simon.hardy@itdev.co.uk; 
Received: from DB8PR08MB5257.eurprd08.prod.outlook.com (10.255.18.14) by
 DB8PR08MB4985.eurprd08.prod.outlook.com (20.179.15.214) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.2835.18; Wed, 18 Mar 2020 22:17:33 +0000
Received: from DB8PR08MB5257.eurprd08.prod.outlook.com
 ([fe80::ccae:4f34:1ab9:946e]) by DB8PR08MB5257.eurprd08.prod.outlook.com
 ([fe80::ccae:4f34:1ab9:946e%6]) with mapi id 15.20.2814.021; Wed, 18 Mar 2020
 22:17:33 +0000
Date: Wed, 18 Mar 2020 22:17:30 +0000
From: Simon Hardy <simon.hardy@itdev.co.uk>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Verifier running out of memory on ieee1275/powerpc64
Message-ID: <20200318221729.GA4451@itdev.co.uk>
References: <a09d69a2-8e3d-54ba-394e-4c7090ce2df3@linux.ibm.com>
 <20200318155906.GC2186@itdev.co.uk>
 <7ba9fa0c-75ad-e3c7-77ab-08b983ccae30@linux.ibm.com>
 <8066faa6-3879-91a2-80c6-c5ca6c753a7b@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <8066faa6-3879-91a2-80c6-c5ca6c753a7b@linux.ibm.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-ClientProxiedBy: LO2P265CA0350.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:d::26) To DB8PR08MB5257.eurprd08.prod.outlook.com
 (2603:10a6:10:e8::14)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from itdev.co.uk (82.24.20.222) by
 LO2P265CA0350.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:d::26) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.2835.18 via Frontend Transport; Wed, 18 Mar 2020 22:17:32 +0000
X-Originating-IP: [82.24.20.222]
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 64eb7744-413c-4bdb-0423-08d7cb8a27ad
X-MS-TrafficTypeDiagnostic: DB8PR08MB4985:
X-Microsoft-Antispam-PRVS: <DB8PR08MB4985C3E7D86A2D854F793302BCF70@DB8PR08MB4985.eurprd08.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-Forefront-PRVS: 03468CBA43
X-Forefront-Antispam-Report: SFV:NSPM;
 SFS:(10009020)(366004)(376002)(136003)(39830400003)(396003)(346002)(199004)(55016002)(52116002)(33656002)(2616005)(508600001)(5660300002)(16526019)(26005)(44832011)(956004)(186003)(1076003)(86362001)(66946007)(66476007)(316002)(66556008)(7696005)(8676002)(81156014)(36756003)(81166006)(6916009)(8936002)(2906002);
 DIR:OUT; SFP:1101; SCL:1; SRVR:DB8PR08MB4985;
 H:DB8PR08MB5257.eurprd08.prod.outlook.com; FPR:; SPF:None; LANG:en;
 PTR:InfoNoRecords; A:1; 
Received-SPF: None (protection.outlook.com: itdev.co.uk does not designate
 permitted sender hosts)
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: ibv4T/N0hng8PqbRBDXKyx9Pd4YDcPdIHn5oTgFh5OnuCZetUaK6Y6op+A3ThYn6ub5QfPayUAgkuVaBBccniwHxlC4qh+lvBNAhMBdjwjhXReGiNuetpDULaCwshSVOEnKpZk/MloCNJohIuvkaY95jly7f36whaI3Q+/FS4YE1W0u/tU6CPP/hi2uFRIrV7J7a+BvOaFBFpmDBkKe0qbAvWRgYRH+6vDAdld2apIK78auH+v1nUPGL6KejNNFwnDWOUnWc10Y4ei6PkDdDJoX5Zlzl9vJ9d1JRMBrN/ke0eKjTgzBgg2kpZIYL0eghAiw6MEyLXLm2N7RbuZYD8icN7AjUHwXwMO/WcyIkDHCeGq/8w9dl3rZ9EyNN212pnRyL1QVEd1QjfRTErV5MLb5kF4QrfL/owiJVAfTt8FKV7aVJsrIXwM1QSZjzqzjl
X-MS-Exchange-AntiSpam-MessageData: o3Xl85+kyiibQIbgLt8kYvEmOuT53QwK5mVNyF5cKGvSGuFd11hszRe9n/lT8i0qnEQ0qqNFelYlaQtvAMP8YUJEKHQgHd8sWdc8y2RotAROJflyCYjv8o9h4DcYsGKozfP6kRTCAB5dOB5bGXGF9Q==
X-OriginatorOrg: itdev.co.uk
X-MS-Exchange-CrossTenant-Network-Message-Id: 64eb7744-413c-4bdb-0423-08d7cb8a27ad
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Mar 2020 22:17:33.0148 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 2d2930c4-2251-45b4-ad79-3582c5f41740
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uL3l1aVUbkG9vlmzO7F4xgonghj89PjQX5ncPkPA6H99QuQ6DQZqnDQGsBDDFijvVljaxZydMhHzMLdk0o+X2w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR08MB4985
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 40.107.7.57
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 18 Mar 2020 22:17:40 -0000

> > I was wondering whether it would not be possible to load the raw file
> > into memory, pass it to the firmware for hashing (and logging) via the
> > verifier, and if we do not trust that the firmware treated the file data
> > as a read-only array, load the file again into the same array right
> > after. This way we wouldn't need more memory. [*] However, I am not sure
> > how it fits into the architecture with the verifiers or whether the TPM
> > verifier would have to take on a special role (possibly with a flag)
> > then.
> > 
> > You didn't pick up on the idea of a bigger heap. Is there a problem with
> > the heap size somehow? My machine has GBs of memory, so it really
> > shouldn't be a problem to get memory.
> 
> I think that's the problem to solve, at least for this platform, since none
> of the verifiers will work due to the memory exhaustion issue.

Increasing the heap size may be the easiest way for you to solve this
problem. I am not so familiar with the issues around doing this, but I
have seen recent discussion on this list.

The reason there is extra memory usage is that the verifier framework is
built on top of the file filter framework. The process is:
1. The file is opened using grub_file_open.
2. The verifier framework opens the underlying file and reads all of it
into a new heap-allocated memory buffer.
3. The verifier framework provides the buffer to the verifiers for
verification.
4. The verifier framework returns a file handle.
5. Read operations on this file handle are served by copying from the
verification buffer.
6. The file is closed. The verification framework frees its buffer.

There are good reasons for doing this. It is more secure to ensure that
verification is applied to the same data that is actually used. (An
attacker could give you different data on a second read from the disk.)
Some verifiers, like the TPM, prefer to receive the data in a single
chunk. Existing code depends on the open/read/seek/close file access
model.

The problem you have run into is that where you have a use case that
involves loading a large file into memory then you need enough free
memory to hold two copies of that file.

Ideally there would be an alternative grub_file_read_all function that
loads the contents of a named file to a user-provided memory buffer.
This doesn't look like it would be simple or easy, for example I don't
know how this would work for compressed files.


