Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jMsSk-000271-M4
	for mharc-grub-devel@gnu.org; Fri, 10 Apr 2020 08:08:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35512)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1jMsSf-00023N-IH
 for grub-devel@gnu.org; Fri, 10 Apr 2020 08:08:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1jMsSb-0003KO-Qf
 for grub-devel@gnu.org; Fri, 10 Apr 2020 08:08:41 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:40800)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1jMsSb-0003Jn-Gv
 for grub-devel@gnu.org; Fri, 10 Apr 2020 08:08:37 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 03AC3wNt111525;
 Fri, 10 Apr 2020 12:08:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=mime-version :
 message-id : date : from : to : cc : subject : references : in-reply-to :
 content-type : content-transfer-encoding; s=corp-2020-01-29;
 bh=LZTB9uDfoRhueQLaoFNtz2bmxnkiY/M/jzdzpI8y83s=;
 b=hJTMkND2EjwbDAsMigTD++gEDEidSdLX7UxvrCnX5yjP/phz+Gt3pLlEpCIsNP8OajxI
 Qx6k9bZhRcEB3eaiM/op2y31zXnW4ZRJelDXBC0zy3HsaHe7PEX5Y04mJ3gl3OHtZFsA
 fEbi9odl9vBqc8JXcBMnrq7mQ1e68lT5ozwC7kv2wh+DrYTBCthCGD3fBNs9QyFgDLcE
 1gGt4dxQDXynuaZRvcVlS2uZVq0jrkF7xhs/2kTvSOozSC/feXUOBhAK+vMMpxSPpBsj
 kDGUB4908vCi8kMNOf59giqiol1YCu2eQLH9lBaDcsXDGNOKl2yaH7NkpldbSTNT1axm lw== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by userp2130.oracle.com with ESMTP id 3091m3p3tk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Apr 2020 12:08:15 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 03AC1uCC053964;
 Fri, 10 Apr 2020 12:06:15 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
 by aserp3020.oracle.com with ESMTP id 3091mcaa4h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Apr 2020 12:06:14 +0000
Received: from abhmp0006.oracle.com (abhmp0006.oracle.com [141.146.116.12])
 by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id 03AC65xE030681;
 Fri, 10 Apr 2020 12:06:05 GMT
Received: from tomti.i.net-space.pl (/10.175.169.228) by default (Oracle
 Beehive Gateway v4.0) with ESMTP ; Fri, 10 Apr 2020 05:05:52 -0700
USER-AGENT: NeoMutt/20170113 (1.7.2)
MIME-Version: 1.0
Message-ID: <20200410120548.wry6gvmjhr6paomw@tomti.i.net-space.pl>
Date: Fri, 10 Apr 2020 05:05:48 -0700 (PDT)
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif@nuviainc.com>
Cc: grub-devel@gnu.org, eschwartz@archlinux.org, floppym@gentoo.org,
 javierm@redhat.com, olaf@aepfle.de, phcoder@gmail.com, pjones@redhat.com
Subject: Re: [PATCH v2 3/4] INSTALL/configure: Update install doc and
 configure comment
References: <20200403124503.12779-1-daniel.kiper@oracle.com>
 <20200403124503.12779-4-daniel.kiper@oracle.com>
 <20200407111609.GM14075@vanye>
In-Reply-To: <20200407111609.GM14075@vanye>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9586
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0 mlxscore=0
 malwarescore=0 spamscore=0 adultscore=0 suspectscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2003020000
 definitions=main-2004100101
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9586
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 adultscore=0
 impostorscore=0 malwarescore=0 lowpriorityscore=0 mlxlogscore=999
 priorityscore=1501 clxscore=1015 bulkscore=0 phishscore=0 mlxscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2003020000 definitions=main-2004100101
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
X-List-Received-Date: Fri, 10 Apr 2020 12:08:43 -0000

On Tue, Apr 07, 2020 at 12:16:09PM +0100, Leif Lindholm wrote:
> On Fri, Apr 03, 2020 at 14:45:02 +0200, Daniel Kiper wrote:
> > ..to reflect the GRUB build reality in them.
> >
> > Additionally, fix ./configure command example formatting in INSTALL file.
> >
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> > ---
> >  INSTALL      | 51 +++++++++++++++++++++++++++------------------------
> >  configure.ac | 10 ++++++----
> >  2 files changed, 33 insertions(+), 28 deletions(-)
> >
> > diff --git a/INSTALL b/INSTALL
> > index 8acb40902..d1b3bb60e 100644
> > --- a/INSTALL
> > +++ b/INSTALL
> > @@ -160,12 +160,12 @@ For this example the configure line might look like (more details below)
> >  (some options are optional and included here for completeness but some rarely
> >  used options are omitted):
> >
> > -./configure BUILD_CC=gcc BUILD_PKG_CONFIG=pkg-config --host=amd64-linux-gnu
> > -CC=amd64-linux-gnu-gcc CFLAGS="-g -O2" PKG_CONFIG=amd64-linux-gnu-pkg-config
> > ---target=arm --with-platform=uboot TARGET_CC=arm-elf-gcc
> > -TARGET_CFLAGS="-Os -march=armv6" TARGET_CCASFLAGS="-march=armv6"
> > -TARGET_OBJCOPY="arm-elf-objcopy" TARGET_STRIP="arm-elf-strip"
> > -TARGET_NM=arm-elf-nm TARGET_RANLIB=arm-elf-ranlib LEX=gflex
> > +./configure BUILD_CC=gcc BUILD_PKG_CONFIG=pkg-config --host=amd64-linux-gnu \
> > +  CC=amd64-linux-gnu-gcc CFLAGS="-g -O2" PKG_CONFIG=amd64-linux-gnu-pkg-config \
> > +  --target=arm --with-platform=uboot TARGET_CC=arm-elf-gcc \
> > +  TARGET_CFLAGS="-Os -march=armv6" TARGET_CCASFLAGS="-march=armv6" \
> > +  TARGET_OBJCOPY="arm-elf-objcopy" TARGET_STRIP="arm-elf-strip" \
> > +  TARGET_NM=arm-elf-nm TARGET_RANLIB=arm-elf-ranlib LEX=gflex
>
> So ... probably should have looked more properly at this round 1.
>
> If we are updating this guidance, should we bring it up to date as
> well?
>
> Now we have uefi support in u-boot, the "uboot" platform is the
> exception rather than the norm. It'd be better to specify
> --with-platform=efi.
>
> Secondly, these appear to be flags used when
> building GRUB for Raspberry Pi 1; -march-armv6 is quite outdated and
> could be dropped. (Although I guess it becomes more relevant when seen
> in combination with TARGET_CCASFLAGS.)

What do you think about this:

./configure --host=x86_64-linux-gnu --target=aarch64-linux-gnu \
  --with-platform=efi BUILD_CC=gcc BUILD_PKG_CONFIG=pkg-config \
  HOST_CC=x86_64-linux-gnu-gcc HOST_CFLAGS='-g -O2' \
  PKG_CONFIG=x86_64-linux-gnu-pkg-config TARGET_CC=aarch64-linux-gnu-gcc \
  TARGET_CFLAGS='-Os -march=armv8-a' TARGET_CCASFLAGS='-march=armv8-a' \
  TARGET_OBJCOPY=aarch64-linux-gnu-objcopy \
  TARGET_STRIP=aarch64-linux-gnu-strip TARGET_NM=aarch64-linux-gnu-nm \
  TARGET_RANLIB=aarch64-linux-gnu-ranlib LEX=flex

> Could we add a sentence here going (if switching to efi for the platform):
> "Normally, for building a grub on amd64 with tools to run on amd64 to
> generate images to run on arm, using your Linux distribution's
> packaged cross compiler, the following would suffice:
>
> ./configure --target=arm-linux-gnueabihf --with-platform=efi"

./configure --target=aarch64-linux-gnu --with-platform=efi

> >  You need to use following options to specify tools and platforms. For minimum
> >  version look at prerequisites. All tools not mentioned in this section under
> > @@ -182,28 +182,31 @@ corresponding platform are not needed for the platform in question.
> >
> >    - For host
> >      1. --host= to autoconf name of host.
> > -    2. CC= for gcc able to compile for host
> > -    3. HOST_CFLAGS= for C options for host.
> > -    4. HOST_CPPFLAGS= for C preprocessor options for host.
> > -    5. HOST_LDFLAGS= for linker options for host.
> > -    6. PKG_CONFIG= for pkg-config for host (optional).
> > -    7. Libdevmapper if any must be in standard linker folders (-ldevmapper) (optional).
> > -    8. Libfuse if any must be in standard linker folders (-lfuse) (optional).
> > -    9. Libzfs if any must be in standard linker folders (-lzfs) (optional).
> > -    10. Liblzma if any must be in standard linker folders (-llzma) (optional).
> > +    2. CC= for gcc able to compile for host and target.
>
> But this is incorrect? Apart from where HOST == TARGET? And goes
> against the example updated above.
> Am I missing something?

It is correct, CC applies for host and target...

> > +    3. CFLAGS= for C options for host and target.
> > +    4. HOST_CFLAGS= for C options for host.
> > +    5. HOST_CPPFLAGS= for C preprocessor options for host.
> > +    6. HOST_LDFLAGS= for linker options for host.
> > +    7. PKG_CONFIG= for pkg-config for host (optional).
> > +    8. Libdevmapper if any must be in standard linker folders (-ldevmapper) (optional).
> > +    9. Libfuse if any must be in standard linker folders (-lfuse) (optional).
> > +    10. Libzfs if any must be in standard linker folders (-lzfs) (optional).
> > +    11. Liblzma if any must be in standard linker folders (-llzma) (optional).
> >
> >    - For target
> >      1. --target= to autoconf cpu name of target.
> >      2. --with-platform to choose firmware.
> > -    3. TARGET_CC= for gcc able to compile for target
> > -    4. TARGET_CFLAGS= for C options for target.
> > -    5. TARGET_CPPFLAGS= for C preprocessor options for target.
> > -    6. TARGET_CCASFLAGS= for assembler options for target.
> > -    7. TARGET_LDFLAGS= for linker options for target.
> > -    8. TARGET_OBJCOPY= for objcopy for target.
> > -    9. TARGET_STRIP= for strip for target.
> > -    10. TARGET_NM= for nm for target.
> > -    11. TARGET_RANLIB= for ranlib for target.
> > +    3. CC= for gcc able to compile for host and target.
>
> Same again.

Ditto...

> > +    4. CFLAGS= for C options for host and target.
> > +    5. TARGET_CC= for gcc able to compile for target.
> > +    6. TARGET_CFLAGS= for C options for target.
> > +    7. TARGET_CPPFLAGS= for C preprocessor options for target.
> > +    8. TARGET_CCASFLAGS= for assembler options for target.
> > +    9. TARGET_LDFLAGS= for linker options for target.
> > +    10. TARGET_OBJCOPY= for objcopy for target.
> > +    11. TARGET_STRIP= for strip for target.
> > +    12. TARGET_NM= for nm for target.
> > +    13. TARGET_RANLIB= for ranlib for target.
> >
> >    - Additionally for emu, for host and target.
> >      1. SDL is looked for in standard linker directories (-lSDL) (optional)
> > diff --git a/configure.ac b/configure.ac
> > index fc74ee800..06bc4fb0c 100644
> > --- a/configure.ac
> > +++ b/configure.ac
> > @@ -26,10 +26,12 @@ dnl This is necessary because the target type in autoconf does not
> >  dnl describe such a system very well.
> >  dnl
> >  dnl The current strategy is to use variables with no prefix (such as
> > -dnl CC, CFLAGS, etc.) for the host type, variables with prefix "BUILD_"
> > -dnl (such as BUILD_CC, BUILD_CFLAGS, etc.) for the build type and variables
> > -dnl with the prefix "TARGET_" (such as TARGET_CC, TARGET_CFLAGS, etc.) are
> > -dnl used for the target type. See INSTALL for full list of variables.
> > +dnl CC, CFLAGS, etc.) for the host and target type, variables with
>
> Same again.

...and ditto...

Daniel

