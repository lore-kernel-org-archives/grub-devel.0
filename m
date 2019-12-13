Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ifpkO-0007eB-MK
	for mharc-grub-devel@gnu.org; Fri, 13 Dec 2019 13:33:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45924)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1ifpkL-0007dT-4u
 for grub-devel@gnu.org; Fri, 13 Dec 2019 13:33:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1ifpkI-0000eV-OP
 for grub-devel@gnu.org; Fri, 13 Dec 2019 13:32:59 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:34114)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1ifpkC-0000aC-NQ
 for grub-devel@gnu.org; Fri, 13 Dec 2019 13:32:58 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id xBDIEtu5179070;
 Fri, 13 Dec 2019 18:32:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2019-08-05;
 bh=WkY6sMW9dktboytcuyo8294rcRUxu6eYBFW/Nd2pNZU=;
 b=VG4v7wKQzsd8tNghkW6eJ56hsd94OjpY+OqIB52PXm8KKaVv/GJU4azrMi1Stpu+3BV1
 hr/ZUJnIHjiDrpFAI9CjyHyt6LBbpRWm9Y3hA7NWLThc1NCa/vpbXwqowksJFZMIIlDo
 cH8vDu/hdwgbeWUXjP7TyebHNcgAuxplz+RBSCqtyo8k+dAIEisee+EaVJYA0vBYf2rD
 9BXndMlMbTZRpDoxFp6J3vdhhmTHqXu8Ff3HtoTmOcRvz5+1TUy3xTKj+ltsWlcu/dlj
 X1kGuwqrPceorZ06Vt4u+KOakRfQU5jUtBfsKRCiZXyIG1v1T4FAeq/Viy75o3cGU3em zw== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2130.oracle.com with ESMTP id 2wrw4nqjjk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Dec 2019 18:32:49 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id xBDIEchR095271;
 Fri, 13 Dec 2019 18:32:49 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
 by userp3030.oracle.com with ESMTP id 2wvb99p8s2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Dec 2019 18:32:49 +0000
Received: from abhmp0011.oracle.com (abhmp0011.oracle.com [141.146.116.17])
 by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id xBDIWkXo016207;
 Fri, 13 Dec 2019 18:32:46 GMT
Received: from tomti.i.net-space.pl (/10.175.213.208)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Fri, 13 Dec 2019 10:32:45 -0800
Date: Fri, 13 Dec 2019 19:32:40 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org,
 Peter Jones <pjones@redhat.com>, Adam Jackson <ajax@redhat.com>
Subject: Re: [PATCH v3 1/2] Add grub_util_readlink()
Message-ID: <20191213183240.mujwvbmaltjssgi4@tomti.i.net-space.pl>
References: <20191030104815.25837-1-javierm@redhat.com>
 <20191105114225.cez3earozdphv2om@tomti.i.net-space.pl>
 <b7812dc7-44f8-e643-f733-bbf9e58e630f@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b7812dc7-44f8-e643-f733-bbf9e58e630f@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9470
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=2
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1911140001 definitions=main-1912130143
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9470
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=2 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1911140001
 definitions=main-1912130143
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
X-List-Received-Date: Fri, 13 Dec 2019 18:33:02 -0000

On Fri, Dec 13, 2019 at 03:44:21PM +0100, Javier Martinez Canillas wrote:
> Hello Daniel,
>
> On 11/5/19 12:42 PM, Daniel Kiper wrote:
>
> [snip]
>
> >> --- grub-core/osdep/windows/hostdisk.c
> >> +++ grub-core/osdep/windows/hostdisk.c
> >> @@ -365,6 +365,12 @@ grub_util_mkdir (const char *dir)
> >>    free (windows_name);
> >>  }
> >>
> >> +ssize_t
> >> +grub_util_readlink (const char *name, char *buf, size_t bufsize)
> >> +{
> >> +  return readlink(name, buf, bufsize);
> >> +}
> >> +
> >>  int
> >>  grub_util_rename (const char *from, const char *to)
> >>  {
> >
> > This change breaks Windows build. I think that you should drop it and
> > do some #ifdefery in patch #2. I mean I would leave existing code for
> > Windows only and add new code for POSIX compliant systems.
> >
>
> Ok, will do.
>
> [snip]
>
> >>  #if defined (__NetBSD__)
> >> diff --git include/grub/osdep/hostfile_windows.h include/grub/osdep/hostfile_windows.h
> >> index bf6451b6db4..8c92d0591bb 100644
> >> --- include/grub/osdep/hostfile_windows.h
> >> +++ include/grub/osdep/hostfile_windows.h
> >> @@ -41,6 +41,8 @@ typedef struct grub_util_fd_dir *grub_util_fd_dir_t;
> >>
> >>  int
> >>  grub_util_rename (const char *from, const char *to);
> >> +ssize_t
> >> +grub_util_readlink (const char *name, char *buf, size_t bufsize);
> >>  int
> >>  grub_util_unlink (const char *name);
> >>  void
> >
> > This change is also probably not needed then...
> >
>
> Do we really need this grub_util_readlink() indirection level then?
> Can the #ifdef code for POSIX just use readlink(2) directly?

I think that yes/no because after dropping Windows code you still have two
variants. So, I would leave this grub_util_readlink() indirection as is.

Daniel

