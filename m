Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ifp9K-0000t4-0a
	for mharc-grub-devel@gnu.org; Fri, 13 Dec 2019 12:54:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54551)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1ifp9F-0000l6-GX
 for grub-devel@gnu.org; Fri, 13 Dec 2019 12:54:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1ifp9E-0007v5-10
 for grub-devel@gnu.org; Fri, 13 Dec 2019 12:54:41 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:50548)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1ifp9D-0007se-Mz
 for grub-devel@gnu.org; Fri, 13 Dec 2019 12:54:39 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id xBDHsYWw163517;
 Fri, 13 Dec 2019 17:54:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2019-08-05;
 bh=B+vyT3Bm0uYmIlRDQ1qQUN1O0bkuvVHVWHdKbxlM3mQ=;
 b=dhAvGi2+V4SkmlBM7GV7TG2TZPsbQfQS4tAqmL48WagESdNtz5Cy40K6zvlKr9PVgMIa
 p2YzGOa2zk5pnejb/DM8al04yKS0YV2cdP4cTrnvZufJTNL/te8FwAp690VneQx9qhvh
 B/+LvxYWz1QLbAqFdHM0aYJDIvZYmzo1HEXYbXWaQF0J2DTm0pPw7bNsYQoiBRY+HHxi
 /RnrwJQJHQvezHxkr/Fnym/FGynvmnvdKjxf6U6z36p19BJxeGdyBNTH4gmrWCkqpSHx
 8RvsUqaX0BUMjlQ5OrKwDCnlg6GM/stEy2VV8ZP8TmS4dESe8MUkw16pWx3ehLgmlsHJ 0w== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2130.oracle.com with ESMTP id 2wrw4nqcdr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Dec 2019 17:54:35 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id xBDHsGXE039186;
 Fri, 13 Dec 2019 17:54:35 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
 by userp3030.oracle.com with ESMTP id 2wvb99k8kr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Dec 2019 17:54:30 +0000
Received: from abhmp0018.oracle.com (abhmp0018.oracle.com [141.146.116.24])
 by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id xBDHrUid025679;
 Fri, 13 Dec 2019 17:53:33 GMT
Received: from tomti.i.net-space.pl (/10.175.213.208)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Fri, 13 Dec 2019 09:53:15 -0800
Date: Fri, 13 Dec 2019 18:53:09 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: Daniel Kiper <dkiper@net-space.pl>,
 "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
 The development of GRUB 2 <grub-devel@gnu.org>,
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
Subject: Re: [PATCH v5 4/5] normal/main: Search for specific config files for
 netboot
Message-ID: <20191213175309.q5folmxmrfy5k6mq@tomti.i.net-space.pl>
References: <20191029141612.29488-1-javierm@redhat.com>
 <20191029141612.29488-5-javierm@redhat.com>
 <CAEaD8JOJXWuV+bBqK+ROjyKW3q-Hdc_nGHzDEfoEjs5=pRDUNw@mail.gmail.com>
 <8509c8d0-69f7-f207-e73b-47e666ebc7be@redhat.com>
 <CAEaD8JNcfawXb1esy+GKv0c-ueO_BaFuGyPPcGCh6EW_ukbi-g@mail.gmail.com>
 <b445aaf2-8324-5b9f-11bf-36099aef716a@redhat.com>
 <20191129154635.77b4gp2nyq3gfhq3@tomti.i.net-space.pl>
 <929b625e-8849-a364-3339-ffca1858ca55@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <929b625e-8849-a364-3339-ffca1858ca55@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9470
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1911140001 definitions=main-1912130142
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9470
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1911140001
 definitions=main-1912130142
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.86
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
X-List-Received-Date: Fri, 13 Dec 2019 17:54:43 -0000

On Fri, Dec 13, 2019 at 03:28:37PM +0100, Javier Martinez Canillas wrote:
> On 11/29/19 4:46 PM, Daniel Kiper wrote:
> > On Wed, Oct 30, 2019 at 06:02:35PM +0100, Javier Martinez Canillas wrote:
> >> On 10/30/19 2:45 PM, Vladimir 'phcoder' Serbinenko wrote:
> >>> We had a discussion with Daniel and agreed on following:
> >>> 1) we accept the feature
> >>
> >> Great, thanks.
> >>
> >>> 2) we want to have an option to specify grub config file. And if this
> >>> option is present, the scanning would be disabled
> >>
> >> Sure, you mentioned that this should be a DHCP option. Which option were
> >> you thinking that could be used for this?
> >
> > We took closer look at DHCP RFC and it seems to us that it is more
> > complicated than we expected. So, let's do this differently. Please add
>
> Yes, I also took a closer look at the RFC and didn't see how what you
> proposed could be done.

It can be done using Vendor Class Identifier (60) and Vendor Specific
Information (43) options. Though it will complicate the GRUB code
needlessly at this point. So, it can be done if there are real users
for it and they are able properly define exchange between the DHCP
server and client.

> > a variable which can be used to disable this feature. However, it should
> > be noted in the GRUB doc that this variable has to be set in early
> > config file.
> >
>
> I don't know if that could work, since this logic is to fetch the config
> file where this variable could be set (or a load_env command invoked to
> load these from an env file).

"man grub-mkimage" and look for "early config"...

> Another option is to have this feature under a configure flag that will
> be disabled by default. Then distros that want the feature can enable it.

If we want to go that way I prefer runtime option for grub-mkimage/grub-mkstandalone
instead of build time configure option.

Daniel

