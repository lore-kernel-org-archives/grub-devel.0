Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iT4Lo-0001LJ-Gc
	for mharc-grub-devel@gnu.org; Fri, 08 Nov 2019 08:30:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:55578)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <mtottenh@akamai.com>) id 1iT4Ll-0001FS-2Q
 for grub-devel@gnu.org; Fri, 08 Nov 2019 08:30:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <mtottenh@akamai.com>) id 1iT4Li-0002VU-MG
 for grub-devel@gnu.org; Fri, 08 Nov 2019 08:30:51 -0500
Received: from mx0b-00190b01.pphosted.com ([2620:100:9005:57f::1]:62070)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <mtottenh@akamai.com>) id 1iT4Li-0002VF-BU
 for grub-devel@gnu.org; Fri, 08 Nov 2019 08:30:50 -0500
Received: from pps.filterd (m0050102.ppops.net [127.0.0.1])
 by m0050102.ppops.net-00190b01. (8.16.0.42/8.16.0.42) with SMTP id
 xA8DRv2P017383; Fri, 8 Nov 2019 13:30:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akamai.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=jan2016.eng;
 bh=masVDDAhLC8smvM93uBDSEAcveH7qq8XuFCd9HTLXts=;
 b=efgh4pha5jQozYy7MV1DSiVzlhtzRV05mZnh1e4gEn3C1w1qFQc2HPVunqqwtLVlew85
 IqJBvj+uXjM2Sl2wIpOdHUJ6CaDIkTibcl/R7Zny96qh1WPbFjRCBdLnNO5FwaxONfFc
 r/r982630kQF2obb+zGqihXyyOFerTpMJfRsbL+AeeCBiKr8DxAoY77h/8nsEtjkgrvR
 977n+LtIUP3IIYMo2gqrus4x4T80JHhiPftbE8bH9p7Af9xAGCuFDl9j8lu+xafWa+N2
 18TGhzEgNsi6Z6PEjAiHZ8uJVxBEPWCLxlH5tDS6t6YkfXKdgqyCuDxBm0uGgzp8Kkwn 5w== 
Received: from prod-mail-ppoint7 (prod-mail-ppoint7.akamai.com [96.6.114.121]
 (may be forged))
 by m0050102.ppops.net-00190b01. with ESMTP id 2w41v7tk0y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 08 Nov 2019 13:30:47 +0000
Received: from pps.filterd (prod-mail-ppoint7.akamai.com [127.0.0.1])
 by prod-mail-ppoint7.akamai.com (8.16.0.27/8.16.0.27) with SMTP id
 xA8DKU1T016522; Fri, 8 Nov 2019 08:30:46 -0500
Received: from email.msg.corp.akamai.com ([172.27.123.53])
 by prod-mail-ppoint7.akamai.com with ESMTP id 2w4210fhes-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-SHA384 bits=256 verify=NOT);
 Fri, 08 Nov 2019 08:30:46 -0500
Received: from usma1ex-cas4.msg.corp.akamai.com (172.27.123.57) by
 usma1ex-dag3mb6.msg.corp.akamai.com (172.27.123.54) with Microsoft SMTP
 Server (TLS) id 15.0.1473.3; Fri, 8 Nov 2019 08:30:28 -0500
Received: from lon-lp55b.london.corp.akamai.com (172.29.67.77) by
 usma1ex-cas4.msg.corp.akamai.com (172.27.123.57) with Microsoft SMTP Server
 id 15.0.1473.3 via Frontend Transport; Fri, 8 Nov 2019 05:30:28 -0800
Received: by lon-lp55b.london.corp.akamai.com (Postfix, from userid 37336)
 id A0134E041C; Fri,  8 Nov 2019 13:30:28 +0000 (GMT)
Date: Fri, 8 Nov 2019 13:30:28 +0000
From: Max Tottenham <mtottenh@akamai.com>
To: Patrick Steinhardt <ps@pks.im>
CC: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: [PATCH v2 2/6] json: Implement wrapping interface
Message-ID: <20191108133028.GF20442@lon-lp55b.london.corp.akamai.com>
References: <20191105125438.GA20442@lon-lp55b.london.corp.akamai.com>
 <20191105131213.GA177916@ncase>
 <20191106115319.wx2qowxk22xo4zot@tomti.i.net-space.pl>
 <20191106145752.GE20442@lon-lp55b.london.corp.akamai.com>
 <20191106202052.GA93095@ncase> <20191107025130.GA64831@lon-mpk47.lan>
 <20191107062643.GA2544@ncase>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20191107062643.GA2544@ncase>
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:, ,
 definitions=2019-11-08_04:, , signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=1
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1910280000 definitions=main-1911080132
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.95,18.0.572
 definitions=2019-11-08_04:2019-11-08,2019-11-08 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=1
 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 mlxlogscore=999 spamscore=0
 malwarescore=0 priorityscore=1501 impostorscore=0 bulkscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-1910280000
 definitions=main-1911080134
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 2620:100:9005:57f::1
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
X-List-Received-Date: Fri, 08 Nov 2019 13:30:54 -0000

On 11/07, Patrick Steinhardt wrote:
> On Thu, Nov 07, 2019 at 02:51:30AM +0000, Max Tottenham via Grub-devel wrote:
> > On 11/06, Patrick Steinhardt wrote:
> > > 
> > > The reason is that we'd have to include "jsmn.h" in
> > > "include/grub/json.h" to make `jsmntok_t` available. I definitely
> > > want to avoid this in order to not leak any decls from jsmn into
> > > users of "json.h" and to be able to have "jsmn.h" live in
> > > "grub-core/lib/json". It's also not possible to have a forward
> > > declaration here due to how `jsmntok_t` is declared.
> > > 
> > > Patrick
> > 
> > 
> > In which case, looking again at this patchset - grub_json_t
> > is always used as an opaque value by consumers of json.h .
> > 
> > Why not put a forward declaration of grub_json_t in include/grub/json.h,
> > and stick the implementation in grub-core/lib/json.c :
> > 
> >   include/grub/json.h:
> > 
> >     typedef struct grub_json_t grub_json_t;
> >   
> >   grub-core/lib/json.c:
> >   ...
> >   #include <grub/json.h>
> >   #include "jsmn.h"
> >   ...
> >   struct grub_json_t {
> >         jsmntok_t* tokens;
> >         ...
> >   };
> > 
> > 
> > Unless there is something I'm missing doesn't the above achieve the
> > desired result? 
> 
> If we'd do that, all calls to `grub_json_get{child,value}` would
> have to return a dynamically allocated `grub_json_t` structure as
> the storage size of `grub_json_t` would not be known at compile
> time and thus cannot be allocated on the caller's stack. Right
> now, the caller can just declare the structure on-stack and have
> the interface fill up these structures for him, without any need
> for dynamic memory allocation.
> 
> Patrick

Ah, good point. I've been thinking about this for a while and I think
dealing with casts from void* really is the best we can do.

Perhaps jsmn upstream would accept a patch that does:

  - typedef struct {
  + typedef struct jsmntok_t {
    ...
    } jsmntok_t;

If they do we could revisit this later.
  
-- 
Max Tottenham       | mtottenh@akamai.com
Senior Software Engineer, Server Platform Engineering
/(* Akamai Technologies

