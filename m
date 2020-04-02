Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jK3Kc-0002DM-Q0
	for mharc-grub-devel@gnu.org; Thu, 02 Apr 2020 13:08:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43283)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1jK3KZ-00025m-7z
 for grub-devel@gnu.org; Thu, 02 Apr 2020 13:08:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1jK3KX-0007NU-SZ
 for grub-devel@gnu.org; Thu, 02 Apr 2020 13:08:38 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:36524)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1jK3KX-0007MV-JE
 for grub-devel@gnu.org; Thu, 02 Apr 2020 13:08:37 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 032GvVD5146230;
 Thu, 2 Apr 2020 17:08:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2020-01-29;
 bh=wFROjuRysl8nrjeQNqUmaVkDc2K1QEmBRs0JrrTR+uU=;
 b=r+P21NoRahVvWBgevNiDo+bv7iZwJeOROBmzb2I08u1KahupoAWrT+Doj6n3GNgPigRZ
 kkimrsx11jV/Ll2SuQ2d8ND/f2wvguG0BiHrAUpJvIyWyyMWFFJFkAdSCQIrycBxrwBC
 vZEbHxgk2WrSjc3VenQDQB6mD/Wuq2CeJTTebWfd5wuoPV9QE5dU0Ye+o7uDIAaEUu1C
 /hi4LZ4xLvdLd8K+1aAf1k9KFCheCXPnTllHRbgydXwSfFhSryY7Qa8CUq8ppEaHB8b+
 WucRbwuid3VKWk3sXTc7D4O3j4XGAe/bZ8zJYjXbFQMPJxr5F1u9NubYPiBqh87VW/u+ DQ== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2120.oracle.com with ESMTP id 303yunfbp5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 02 Apr 2020 17:08:30 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 032H8KH1115718;
 Thu, 2 Apr 2020 17:08:29 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
 by userp3020.oracle.com with ESMTP id 302ga2sawm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 02 Apr 2020 17:08:28 +0000
Received: from abhmp0014.oracle.com (abhmp0014.oracle.com [141.146.116.20])
 by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id 032H8PvK018794;
 Thu, 2 Apr 2020 17:08:26 GMT
Received: from tomti.i.net-space.pl (/10.175.171.156)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Thu, 02 Apr 2020 10:08:25 -0700
Date: Thu, 2 Apr 2020 19:08:21 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif@nuviainc.com>
Cc: grub-devel@gnu.org, javierm@redhat.com, olaf@aepfle.de, phcoder@gmail.com, 
 pjones@redhat.com
Subject: Re: [PATCH 1/3] configure: Enforce gnu99 C language standard
Message-ID: <20200402170821.zxs3cl43g6tsxcy2@tomti.i.net-space.pl>
References: <20200402150750.6665-1-daniel.kiper@oracle.com>
 <20200402150750.6665-2-daniel.kiper@oracle.com>
 <20200402162833.GQ7468@vanye>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200402162833.GQ7468@vanye>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9579
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 mlxlogscore=999 bulkscore=0 mlxscore=0 spamscore=0 adultscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2003020000 definitions=main-2004020133
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9579
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 lowpriorityscore=0
 malwarescore=0 adultscore=0 priorityscore=1501 mlxlogscore=999 bulkscore=0
 suspectscore=0 mlxscore=0 spamscore=0 impostorscore=0 clxscore=1015
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2003020000
 definitions=main-2004020133
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.78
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
X-List-Received-Date: Thu, 02 Apr 2020 17:08:40 -0000

On Thu, Apr 02, 2020 at 05:28:33PM +0100, Leif Lindholm wrote:
> On Thu, Apr 02, 2020 at 17:07:48 +0200, Daniel Kiper wrote:
> > Commit d5a32255d (misc: Make grub_strtol() "end" pointers have safer
> > const qualifiers) introduced "restrict" keyword into some functions
> > definitions. This keyword was introduced in C99 standard. However, some
> > compilers by default may use C89 or something different. This behavior
> > leads to the breakage during builds when c89 or gnu89 is in force. So,
> > let's enforce gnu99 C language standard for all compilers. This way
> > a bit random build issue will be fixed and the GRUB source will be
> > build consistently regardless of type and version of the compiler.
> >
> > It was decided to use gnu99 C language standard because it fixes the
> > issue mentioned above and also provides some useful extensions which are
> > used here and there in the GRUB source. Potentially we can use gnu11 too.
> > However, this may reduce pool of older compilers which can be used to
> > build the GRUB. So, let's live with gnu99 until we do not discover that
> > we strongly require a feature from newer C standard.
> >
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> > ---
> >  configure.ac | 11 +++++++++--
> >  1 file changed, 9 insertions(+), 2 deletions(-)
> >
> > diff --git a/configure.ac b/configure.ac
> > index 88c0adbae..b7f40a1c3 100644
> > --- a/configure.ac
> > +++ b/configure.ac
> > @@ -75,9 +75,16 @@ grub_TRANSFORM([grub-sparc64-setup])
> >  grub_TRANSFORM([grub-render-label])
> >  grub_TRANSFORM([grub-file])
> >
> > -# Optimization flag.  Allow user to override.
> > +if test "x$BUILD_CFLAGS" = x; then
> > +  BUILD_CFLAGS='-std=gnu99'
> > +fi
> > +
> > +if test "x$HOST_CFLAGS" = x; then
> > +  HOST_CFLAGS='-std=gnu99'
> > +fi
> > +
> >  if test "x$TARGET_CFLAGS" = x; then
> > -  TARGET_CFLAGS="$TARGET_CFLAGS -Os"
> > +  TARGET_CFLAGS='-Os -std=gnu99'
> >  fi
>
> Do these not add -std=gnu99 only if *_CFLAGS are not specified?

Exactly...

> Would we not want to override these always?
>
> For example, Debian/Ubuntu override HOST_CFLAGS when building grub.

I was not sure about it. So, after some thinking I decided to give
a user a chance to override C language type using *_CFLAGS. However,
I am not so strongly tied to that. If you think we should add
"-std=gnu99" unconditionally I am OK with that.

Daniel

