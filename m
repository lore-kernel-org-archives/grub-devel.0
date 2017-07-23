Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dZLcn-0006oK-T8
	for mharc-grub-devel@gnu.org; Sun, 23 Jul 2017 14:29:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41005)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dZLck-0006nu-MQ
	for grub-devel@gnu.org; Sun, 23 Jul 2017 14:29:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dZLci-00062p-TA
	for grub-devel@gnu.org; Sun, 23 Jul 2017 14:29:02 -0400
Received: from mail-yw0-x244.google.com ([2607:f8b0:4002:c05::244]:33210)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dZLci-00062S-Ms
	for grub-devel@gnu.org; Sun, 23 Jul 2017 14:29:00 -0400
Received: by mail-yw0-x244.google.com with SMTP id a7so1645670ywi.0
	for <grub-devel@gnu.org>; Sun, 23 Jul 2017 11:28:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=tU6GGuq9UVAq9cszSQAjFQpoLISq61fdkjM07q37p3E=;
	b=N3fjNP+VygEkPmthSQHVLQ6DPRoSLg8hYs64594cYnI68McqMpR12jjE723tf5qV4t
	c/+rIUgUgqRd36PEGo3RKNxCzOVARg94rlPGItARJJHjCvsw/kzwANwl6/5ppJwNNwaG
	iD3njAK4+A9zeQXlBQv80WZH1NMb1M2qjGbRXOLEHIkw+xjznXBI2HzjeZpyXlc0A+Az
	Vn2Renv5NMiYaphHQMsfb4g10lS0tPQvcpIP5PROgsZJfxTfeGnxpFgPf/5F048ssrhC
	4tzGWCOczFROKxrwAgV4wLa1kkItsXP93u7IFpBmV3vvxEBM99mdHfcG8mdbnuqq54tK
	9w0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=tU6GGuq9UVAq9cszSQAjFQpoLISq61fdkjM07q37p3E=;
	b=R4rtDsfKPk8+x6tVTtvSWAJnCd5Ge0mjQts2mmRigDOUSglerFFuiZkJy218FgH5TI
	ZzU0R11RMvaDT/ApUiCDftdEH/ehociCZ8v79l82DnAvdVpUrXshnrCNpGTg4Lm7bB+r
	zkA0VxeOc77kSXmo7IwFUQXnzQUbG5xuGMMW1aA8R0ujFvj1WckUevIMzC/WK1xZf53x
	RYClIQHPO3K9Jq/jYrWxF+kPd9O5Iga0+tJJNnW8AbQMH3jo38mMyG6oLrdXE4ch9R+q
	yRUqQ3Ox88KLnvWzH23ZrQq1s1Ju0LRAyadtgU39lxVVM8sBYl2/rV2qLJg7Wvk3u/tQ
	bUKg==
X-Gm-Message-State: AIVw112lCQUZnlisYiFqBrVzlHXIJGQAsCwFKwlfaRXDH66mYiLyNjT/
	JB1gHQoN28hvx60W8lcGrcoNEHikhI5O
X-Received: by 10.129.146.15 with SMTP id j15mr11311465ywg.283.1500834538226; 
	Sun, 23 Jul 2017 11:28:58 -0700 (PDT)
MIME-Version: 1.0
References: <cover.1494742247.git.nvinson234@gmail.com>
	<9f3e26bb-9956-65f9-e7e3-3e55be4c818a@gmail.com>
In-Reply-To: <9f3e26bb-9956-65f9-e7e3-3e55be4c818a@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 23 Jul 2017 18:28:47 +0000
Message-ID: <CAEaD8JNgAABgw6Xv4yZvCfGvB1M9b3CVFAC6QXst3Eq+T2N7-w@mail.gmail.com>
Subject: Re: [GRUB PARTUUID PATCH V4 0/3] Add PARTUUID detection support
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="94eb2c094216848a540555004515"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::244
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 23 Jul 2017 18:29:04 -0000

--94eb2c094216848a540555004515
Content-Type: text/plain; charset="UTF-8"

I plan to allocate entire day this week to grub. I plan on burning down the
backlog

On Sun, Jul 23, 2017, 20:02 Nick Vinson <nvinson234@gmail.com> wrote:

> Hello,
>
> I submitted this patch set back in May and have not heard anything.  I
> noticed it also has not been merged into the GRUB tree.  Is there some
> issue with the patches that I still need to fix?  If so, please let me
> know so I can make the corrections and submit an updated patch set.
>
> Thanks,
> Nicholas Vinson
>
> On 05/14/2017 09:26 AM, Nicholas Vinson wrote:
> > This is an updated patch set for PARTUUID support.  I've retested
> > against GRUB 2.03 and found no errors.  Because including Steve Kenton's
> > patches in the last iteration caused confusion, I have removed them from
> > this version.  I have also removed the flex-2.6.3 compatibility patch as
> > flex-2.6.4 has been released and is not affected by the same issues.
> >
> > Thanks,
> > Nicholas Vinson
> >
> > Changes from Patch v3:
> >     - Removed flex-2.6.3 compatibility patch
> >
> >     - Removed Steve Kenton's patch
> >
> > Changes from Patch v2:
> >     - Added flex-2.6.3 compatibility patch
> >
> >     - Fixed a GPT partition read error
> >
> >     - Added Steve Kenton's patch
> >
> >     - Changed struct grub_part_gpt_type name to struct
> >       grub_part_gpt_part_guid
> >
> >     - Changed grub_part_gpt_type_t typedef name to grub_part_gpt_guid_t
> >
> >     - Added sprint_gpt_guid to Steve Kenton's patch
> >
> >     - Updated v1 and Steve Kenton's patch to use similar methods when
> >       reading partition GUIDs.
> >
> > Changes from Patch v1:
> >     - Added GRUB_ENABLE_LINUX_PARTUUID variable description to grub.texi
> >
> >     - Removed added gpt_part_guid copy logic from
> >       grub_gpt_partition_map_iterate()
> >
> >     - Removed added NT disk signature copy logic from
> >       grub_partition_msdos_iterate()
> >
> >     - Removed modifications to partition number increment logic
> >
> >     - Removed added guid union definition.
> >
> >     - Added GRUB_ENABLE_LINUX_PARTUUID to grub-mkconfig.in export list
> >
> >     - Moved PRINT_GPT_PARTTYPE printing logic to print_gpt_guid()
> >       function in grub-probe.c
> >
> >     - Updated PRINT_GPT_PARTTYPE case to call print_gpt_guid() function
> >       in grub-probe.c.
> >
> >     - Created probe_partuuid() function in grub-probe.c
> >
> >     - Updated print == PRINT_PARTUUID check logic in probe() to call
> >       probe_partuuid().
> >
> >     - Updated UUID logic in 10_linux.in to enable root=PARTUUID feature
> >       only if GRUB_DISABLE_LINUX_UUID is not set to true,
> >       and GRUB_DEVICE_PARTUUID is not empty, GRUB_ENABLE_LINUX_PARTUUID
> >       is set to true.
> >
> > Hello,
> >
> > This is a request to add PARTUUID detection support grub-probe for MBR
> > and GPT partition schemes.  The Linux kernel supports mounting the root
> > filesystem by Linux device name or by the Partition [GU]UID.  GRUB's
> > mkconfig, however, currently only supports specifying the rootfs in the
> > kernel command-line by Linux device name unless an initramfs is also
> > present.  When an initramfs is present GRUB's mkconfig will set the
> > kernel's root parameter value to either the Linux device name or to the
> > filesystem [GU]UID.
> >
> > Therefore, the only way to protect a Linux system from failing to boot
> > when its Linux storage device names change is to either manually edit
> > grub.cfg or /etc/default/grub and append root=PARTUUID=xxx to the
> > command-line or create an initramfs that understands how to mount
> > devices by filesystem [G]UID and let grub-mkconfig pass the filesystem
> > [GU]UID to the initramfs.
> >
> > The goal of this patch set is to enable root=PARTUUID=xxx support in
> > grub-mkconfig, so that users don't have to manually edit
> > /etc/default/grub or grub.cfg, or create an initramfs for the sole
> > purpose of having a robust bootloader configuration for Linux.
> >
> > Thanks,
> > Nicholas Vinson
> >
> > Nicholas Vinson (3):
> >   Update grub_gpt_partentry; centralize guid prints
> >   Add PARTUUID detection support to grub-probe
> >   Update grub script template files
> >
> >  docs/grub.texi               | 13 +++++++
> >  grub-core/disk/ldm.c         |  2 +-
> >  grub-core/partmap/gpt.c      |  4 +--
> >  include/grub/gpt_partition.h |  8 ++---
> >  util/grub-install.c          |  2 +-
> >  util/grub-mkconfig.in        |  3 ++
> >  util/grub-probe.c            | 81
> ++++++++++++++++++++++++++++++++++++--------
> >  util/grub.d/10_linux.in      | 13 +++++--
> >  8 files changed, 101 insertions(+), 25 deletions(-)
> >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c094216848a540555004515
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I plan to allocate entire day this week to grub. I plan on burning down the=
 backlog<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sun, Jul 23,=
 2017, 20:02 Nick Vinson &lt;<a href=3D"mailto:nvinson234@gmail.com">nvinso=
n234@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hello=
,<br>
<br>
I submitted this patch set back in May and have not heard anything.=C2=A0 I=
<br>
noticed it also has not been merged into the GRUB tree.=C2=A0 Is there some=
<br>
issue with the patches that I still need to fix?=C2=A0 If so, please let me=
<br>
know so I can make the corrections and submit an updated patch set.<br>
<br>
Thanks,<br>
Nicholas Vinson<br>
<br>
On 05/14/2017 09:26 AM, Nicholas Vinson wrote:<br>
&gt; This is an updated patch set for PARTUUID support.=C2=A0 I&#39;ve rete=
sted<br>
&gt; against GRUB 2.03 and found no errors.=C2=A0 Because including Steve K=
enton&#39;s<br>
&gt; patches in the last iteration caused confusion, I have removed them fr=
om<br>
&gt; this version.=C2=A0 I have also removed the flex-2.6.3 compatibility p=
atch as<br>
&gt; flex-2.6.4 has been released and is not affected by the same issues.<b=
r>
&gt;<br>
&gt; Thanks,<br>
&gt; Nicholas Vinson<br>
&gt;<br>
&gt; Changes from Patch v3:<br>
&gt;=C2=A0 =C2=A0 =C2=A0- Removed flex-2.6.3 compatibility patch<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- Removed Steve Kenton&#39;s patch<br>
&gt;<br>
&gt; Changes from Patch v2:<br>
&gt;=C2=A0 =C2=A0 =C2=A0- Added flex-2.6.3 compatibility patch<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- Fixed a GPT partition read error<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- Added Steve Kenton&#39;s patch<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- Changed struct grub_part_gpt_type name to struct<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_part_gpt_part_guid<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- Changed grub_part_gpt_type_t typedef name to grub=
_part_gpt_guid_t<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- Added sprint_gpt_guid to Steve Kenton&#39;s patch=
<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- Updated v1 and Steve Kenton&#39;s patch to use si=
milar methods when<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0reading partition GUIDs.<br>
&gt;<br>
&gt; Changes from Patch v1:<br>
&gt;=C2=A0 =C2=A0 =C2=A0- Added GRUB_ENABLE_LINUX_PARTUUID variable descrip=
tion to grub.texi<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- Removed added gpt_part_guid copy logic from<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_gpt_partition_map_iterate()<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- Removed added NT disk signature copy logic from<b=
r>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_partition_msdos_iterate()<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- Removed modifications to partition number increme=
nt logic<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- Removed added guid union definition.<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- Added GRUB_ENABLE_LINUX_PARTUUID to <a href=3D"ht=
tp://grub-mkconfig.in" rel=3D"noreferrer" target=3D"_blank">grub-mkconfig.i=
n</a> export list<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- Moved PRINT_GPT_PARTTYPE printing logic to print_=
gpt_guid()<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0function in grub-probe.c<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- Updated PRINT_GPT_PARTTYPE case to call print_gpt=
_guid() function<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0in grub-probe.c.<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- Created probe_partuuid() function in grub-probe.c=
<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- Updated print =3D=3D PRINT_PARTUUID check logic i=
n probe() to call<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0probe_partuuid().<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- Updated UUID logic in <a href=3D"http://10_linux.=
in" rel=3D"noreferrer" target=3D"_blank">10_linux.in</a> to enable root=3DP=
ARTUUID feature<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0only if GRUB_DISABLE_LINUX_UUID is not set t=
o true,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0and GRUB_DEVICE_PARTUUID is not empty, GRUB_=
ENABLE_LINUX_PARTUUID<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0is set to true.<br>
&gt;<br>
&gt; Hello,<br>
&gt;<br>
&gt; This is a request to add PARTUUID detection support grub-probe for MBR=
<br>
&gt; and GPT partition schemes.=C2=A0 The Linux kernel supports mounting th=
e root<br>
&gt; filesystem by Linux device name or by the Partition [GU]UID.=C2=A0 GRU=
B&#39;s<br>
&gt; mkconfig, however, currently only supports specifying the rootfs in th=
e<br>
&gt; kernel command-line by Linux device name unless an initramfs is also<b=
r>
&gt; present.=C2=A0 When an initramfs is present GRUB&#39;s mkconfig will s=
et the<br>
&gt; kernel&#39;s root parameter value to either the Linux device name or t=
o the<br>
&gt; filesystem [GU]UID.<br>
&gt;<br>
&gt; Therefore, the only way to protect a Linux system from failing to boot=
<br>
&gt; when its Linux storage device names change is to either manually edit<=
br>
&gt; grub.cfg or /etc/default/grub and append root=3DPARTUUID=3Dxxx to the<=
br>
&gt; command-line or create an initramfs that understands how to mount<br>
&gt; devices by filesystem [G]UID and let grub-mkconfig pass the filesystem=
<br>
&gt; [GU]UID to the initramfs.<br>
&gt;<br>
&gt; The goal of this patch set is to enable root=3DPARTUUID=3Dxxx support =
in<br>
&gt; grub-mkconfig, so that users don&#39;t have to manually edit<br>
&gt; /etc/default/grub or grub.cfg, or create an initramfs for the sole<br>
&gt; purpose of having a robust bootloader configuration for Linux.<br>
&gt;<br>
&gt; Thanks,<br>
&gt; Nicholas Vinson<br>
&gt;<br>
&gt; Nicholas Vinson (3):<br>
&gt;=C2=A0 =C2=A0Update grub_gpt_partentry; centralize guid prints<br>
&gt;=C2=A0 =C2=A0Add PARTUUID detection support to grub-probe<br>
&gt;=C2=A0 =C2=A0Update grub script template files<br>
&gt;<br>
&gt;=C2=A0 docs/grub.texi=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0| 13 +++++++<br>
&gt;=C2=A0 grub-core/disk/ldm.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 2 =
+-<br>
&gt;=C2=A0 grub-core/partmap/gpt.c=C2=A0 =C2=A0 =C2=A0 |=C2=A0 4 +--<br>
&gt;=C2=A0 include/grub/gpt_partition.h |=C2=A0 8 ++---<br>
&gt;=C2=A0 util/grub-install.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 2 =
+-<br>
&gt;=C2=A0 util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer" targ=
et=3D"_blank">grub-mkconfig.in</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 3 ++<=
br>
&gt;=C2=A0 util/grub-probe.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 81 =
++++++++++++++++++++++++++++++++++++--------<br>
&gt;=C2=A0 util/grub.d/<a href=3D"http://10_linux.in" rel=3D"noreferrer" ta=
rget=3D"_blank">10_linux.in</a>=C2=A0 =C2=A0 =C2=A0 | 13 +++++--<br>
&gt;=C2=A0 8 files changed, 101 insertions(+), 25 deletions(-)<br>
&gt;<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--94eb2c094216848a540555004515--

