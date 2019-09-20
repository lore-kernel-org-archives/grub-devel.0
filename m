Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iBIHx-0007Eu-Bz
	for mharc-grub-devel@gnu.org; Fri, 20 Sep 2019 08:45:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48159)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1iBIHs-0007Aa-OK
 for grub-devel@gnu.org; Fri, 20 Sep 2019 08:45:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1iBIHq-0005he-RY
 for grub-devel@gnu.org; Fri, 20 Sep 2019 08:45:24 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:44078)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1iBIHq-0005eI-Hh
 for grub-devel@gnu.org; Fri, 20 Sep 2019 08:45:22 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x8KCZb61171774;
 Fri, 20 Sep 2019 12:45:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2019-08-05;
 bh=6I422qLkw5EbRpaRzSxLJVJgJhC10X7zN5BCbXheLY0=;
 b=DN5LXH912q3mFB6HQQAzGcr3tdFYtdMkNzzAS58H0wFwUIdwoScU1nuBl4lkGPrWt9Zd
 +af8ikQRIRrKMjT1fVgFt4L6JbiC6qP6kkSqZpzxZnacDDhH6VxZ1ljqHWu/vOjFkZxN
 JBj6Bq7XFXQaLEMyKarS0S0NlF2W71fmjFcQ4KWne2hwW6hrv87oTnGe2MMSAuNq5+CZ
 z7CZcv3ZBQAVDDCJ4E4XTULXRmVH3ayjwEKnr8Ai8dcZOgujdGgjQvoh7YzKdnw/mJEf
 twD26JJcUkUfG19SU2ofrxu9VOKcqLzigEdB2K5cxqHmr0QHSeYFKZaQWDgpj+BVY+aw VQ== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by userp2130.oracle.com with ESMTP id 2v3vb5a8fh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Sep 2019 12:45:20 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x8KCieHD057096;
 Fri, 20 Sep 2019 12:45:19 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
 by aserp3020.oracle.com with ESMTP id 2v4xe91v59-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Sep 2019 12:45:19 +0000
Received: from abhmp0017.oracle.com (abhmp0017.oracle.com [141.146.116.23])
 by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x8KCjIpO022859;
 Fri, 20 Sep 2019 12:45:18 GMT
Received: from tomti.i.net-space.pl (/10.175.182.30)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Fri, 20 Sep 2019 05:45:18 -0700
Date: Fri, 20 Sep 2019 14:45:14 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Prarit Bhargava <prarit@redhat.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH] Fix bad test on GRUB_DISABLE_SUBMENU.
Message-ID: <20190920124514.zxhf6r62cumygs65@tomti.i.net-space.pl>
References: <20190917155210.4062-1-javierm@redhat.com>
 <20190918125327.icxk7ww4l3tolp3e@tomti.i.net-space.pl>
 <fb3a24a4-a695-5260-6594-33697e9584ae@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fb3a24a4-a695-5260-6594-33697e9584ae@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9385
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=9
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1908290000 definitions=main-1909200122
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9385
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=9 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1908290000
 definitions=main-1909200121
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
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
X-List-Received-Date: Fri, 20 Sep 2019 12:45:26 -0000

On Thu, Sep 19, 2019 at 02:42:05PM +0200, Javier Martinez Canillas wrote:
> Hello Daniel,
>
> On 9/18/19 2:53 PM, Daniel Kiper wrote:
> > On Tue, Sep 17, 2019 at 05:52:10PM +0200, Javier Martinez Canillas wrote:
> >> From: Prarit Bhargava <prarit@redhat.com>
> >>
> >> The file /etc/grub.d/10_linux does
> >>
> >> if [ "x$is_top_level" = xtrue ] && [ "x${GRUB_DISABLE_SUBMENU}" != xy ]; then
> >>
> >> when it should do
> >>
> >> if [ "x$is_top_level" = xtrue ] && [ "x${GRUB_DISABLE_SUBMENU}" != xtrue ]; then
> >>
> >> which results in submenus in /boot/grub2/grub.cfg when
> >> GRUB_DISABLE_SUBMENU="yes".
> >>
> >> Resolves: rhbz#1063414
> >>
> >> Signed-off-by: Prarit Bhargava <prarit@redhat.com>
> >> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> >> ---
> >>
> >>  util/grub.d/10_linux.in | 6 +++++-
> >>  1 file changed, 5 insertions(+), 1 deletion(-)
> >>
> >> diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
> >> index 4532266be68..58defdbd83f 100644
> >> --- a/util/grub.d/10_linux.in
> >> +++ b/util/grub.d/10_linux.in
> >> @@ -261,7 +261,11 @@ while [ "x$list" != "x" ] ; do
> >>      fi
> >>    fi
> >>
> >> -  if [ "x$is_top_level" = xtrue ] && [ "x${GRUB_DISABLE_SUBMENU}" != xy ]; then
> >> +  if [ "x${GRUB_DISABLE_SUBMENU}" = "xyes" ] || [ "x${GRUB_DISABLE_SUBMENU}" = "xy" ]; then
> >> +    GRUB_DISABLE_SUBMENU="true"
> >> +  fi
> >> +
> >> +  if [ "x$is_top_level" = xtrue ] && [ "x${GRUB_DISABLE_SUBMENU}" != xtrue ]; then
> >>      linux_entry "${OS}" "${version}" simple \
> >>      "${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}"
> >
> > Well, I understand the problem but I do not like the patch. Why do you
> > introduce "yes" and do not use "true"? Except GRUB_BUTTON_CMOS_ADDRESS,
> > which is wrong IMO, all variables accept only true/false. So, if you
> > want to add "yes" then do that for all. Otherwise you make only confusion.
>
> Right, the problem is that as you said GRUB_DISABLE_SUBMENU is inconsistent
> with all the other options.
>
> But since most variables use "true", someone who's reading the docs might
> wrongly assume that by "y" it really meant "yes" (since for all others a
> word is used and not a letter). That's what happened in the bug reported.
>
> So this patch makes the option to support all of "y", "yes" and "true" to
> make sure that even if a user gets confused by the documentation, will be
> able to set it.
>
> I don't think that will cause confusion if we fix the doc to mention that
> GRUB_DISABLE_SUBMENU has to be set to "true" like all the other options and
> add a comment in 10_linux.in explaining why it checks for the three values.

Works for me...

> At the very least we need to keep supporting "y" besides "true" to avoid
> regressions for users that set to what the documentation used to mention.

Yep.

> > And there are more files which has the same issue, e.g. util/grub.d/10_hurd.in
>
> You are right, I'll change this in util/grub.d/10_hurd.in as well.

Thanks!

Daniel

