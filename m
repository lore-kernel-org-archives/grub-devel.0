Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aeUuA-0006ag-G5
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 16:47:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41181)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeQwA-0007kL-43
	for grub-devel@gnu.org; Fri, 11 Mar 2016 12:33:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeQw9-0006IS-3e
	for grub-devel@gnu.org; Fri, 11 Mar 2016 12:33:18 -0500
Received: from mail-wm0-x242.google.com ([2a00:1450:400c:c09::242]:35589)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeQw8-0006IO-PA
	for grub-devel@gnu.org; Fri, 11 Mar 2016 12:33:17 -0500
Received: by mail-wm0-x242.google.com with SMTP id n205so3667936wmf.2
	for <grub-devel@gnu.org>; Fri, 11 Mar 2016 09:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=Ix9TVIoJnxrR9/EuZQGgIs3DjzzwgzVWKsNk7METCaA=;
	b=mmft2g0GdELab8OTbVsOu2ShyxgIqOXEGeM6v10no5fivncAaApAhictnfgL/U3tDU
	2ubNXaxcmDrsrG59ysq2DEcQ7pjCoKQsLKbSLETKfAKTYd5mj5Li1zVOFwwmxGTzuemO
	G9TZBj0q5tMWEQHqbQMWRcDNwjn/SYRwwMD6R/2Ok9UW/dW8uWi8mkPB3tkQbNXmE7Nw
	8wmPyUkuEszzYywwXTzGqFkHs/Z1wLVQpwG2Cr0w/CfnJ134xzscibC9Dm3UchNCLyYC
	cfx24Ns/oFJdAPoGGXCIRoTPk35cJJBUQ2wKffYUmgZ3n+cptpeyCMIgeUzHfQyxvSPX
	sukQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=Ix9TVIoJnxrR9/EuZQGgIs3DjzzwgzVWKsNk7METCaA=;
	b=SKTaO7WScU3NuhyO1ZZX6pQ7XIpgjYNscX3HompZqY2gXDwtj6cAcNlHooIwVADDLV
	PIA2RqLySv+NEm83TD1P73KnQrFjvAjBLMt3+wrIZcldjZfLXhZ6mUjPTXyXmqCl6Iw6
	FuKfRTbZ6VX+7u7Wnd6DastjMRc21sO81bY/4uCw6FkEe3kfeRvZ85uWZPp2PxcldbhC
	maJze9BvOZ1NySnSk2+uIYzBvPnqlg19MqD0NnkBfqNwzz36Lyk8bMw11RYhS4rcT+xw
	VdG6MeZDwxm3iPmTeOQ86+1kFGHlDBdgdDTNQKsHeuD6uLV8l8R0Tqf3lXUL2yuCqdCs
	K2TQ==
X-Gm-Message-State: AD7BkJLEdkyR6JDfZIMrBteTkbZ/S620Lrje7DVz4c4VTQODOEgfUHU80V9mnNL3xjQdOoBY2NEKtujOqvzjDA==
MIME-Version: 1.0
X-Received: by 10.28.177.132 with SMTP id a126mr3985322wmf.86.1457717595954;
	Fri, 11 Mar 2016 09:33:15 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Fri, 11 Mar 2016 09:33:15 -0800 (PST)
In-Reply-To: <20160311163233.GD3500@olila.local.net-space.pl>
References: <1456937500-7855-1-git-send-email-daniel.kiper@oracle.com>
	<20160309104838.GK3500@olila.local.net-space.pl>
	<CAEaD8JP3A=-f_kZtSaWxoKeFTcAYNrprkwRPviMEyXan+Ne81g@mail.gmail.com>
	<20160311131400.GX3500@olila.local.net-space.pl>
	<CAEaD8JOsY6DrGRcouuQ8hWQBU4V5S9B5DOCTYZD2Si1otAYeoA@mail.gmail.com>
	<20160311163233.GD3500@olila.local.net-space.pl>
Date: Fri, 11 Mar 2016 18:33:15 +0100
Message-ID: <CAEaD8JM7rP5TC8zrW-LT1vdXaCCj4c5DiS-DnS+xwq4p3iyKPQ@mail.gmail.com>
Subject: Re: [GRUB2 PATCH v3 0/4] multiboot2: Add two extensions
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary=001a114534c67d6657052dc95369
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::242
X-Mailman-Approved-At: Fri, 11 Mar 2016 16:47:25 -0500
Cc: "jgross@suse.com" <jgross@suse.com>,
	"grub-devel@gnu.org" <grub-devel@gnu.org>,
	"eric.snowberg@oracle.com" <eric.snowberg@oracle.com>,
	"arvidjaar@gmail.com" <arvidjaar@gmail.com>,
	"andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>,
	"cardoe@cardoe.com" <cardoe@cardoe.com>,
	"pgnet.dev@gmail.com" <pgnet.dev@gmail.com>,
	"roy.franz@linaro.org" <roy.franz@linaro.org>,
	"ning.sun@intel.com" <ning.sun@intel.com>,
	"david.vrabel@citrix.com" <david.vrabel@citrix.com>,
	"jbeulich@suse.com" <jbeulich@suse.com>,
	"stefano.stabellini@eu.citrix.com" <stefano.stabellini@eu.citrix.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"qiaowei.ren@intel.com" <qiaowei.ren@intel.com>,
	"richard.l.maliszewski@intel.com" <richard.l.maliszewski@intel.com>,
	"gang.wei@intel.com" <gang.wei@intel.com>,
	"fu.wei@linaro.org" <fu.wei@linaro.org>,
	"seth.goldberg@oracle.com" <seth.goldberg@oracle.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 11 Mar 2016 17:33:19 -0000

--001a114534c67d6657052dc95369
Content-Type: text/plain; charset=UTF-8

On Friday, March 11, 2016, Daniel Kiper <daniel.kiper@oracle.com> wrote:

> On Fri, Mar 11, 2016 at 04:44:00PM +0100, Vladimir 'phcoder' Serbinenko
> wrote:
>
> [...]
>
> > multiboot2 spec is a rolling update.
>
> OK. So, I think that we should do this in that way:
>   - apply this patch series after polishing;
>     I hope that it will happen next week,

  - update multiboot2 doc,
>   - add grub_relocator32_efi;
>     should it be 2.02 goal?
>
Only if it's small

>   - agree and add support for ELF relocations;
>     should it be 2.02 goal?
>
Full ELF relocations are definitely not for 2.02

>
> Does it make sense?
>
yes

>
> Daniel
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--001a114534c67d6657052dc95369
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Friday, March 11, 2016, Daniel Kiper &lt;<a href=3D"mailto:danie=
l.kiper@oracle.com">daniel.kiper@oracle.com</a>&gt; wrote:<br><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex">On Fri, Mar 11, 2016 at 04:44:00PM +0100, Vladimir &#39;p=
hcoder&#39; Serbinenko wrote:<br>
<br>
[...]<br>
<br>
&gt; multiboot2 spec is a rolling update.<br>
<br>
OK. So, I think that we should do this in that way:<br>
=C2=A0 - apply this patch series after polishing;<br>
=C2=A0 =C2=A0 I hope that it will happen next week,=C2=A0</blockquote><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #cc=
c solid;padding-left:1ex">
=C2=A0 - update multiboot2 doc,<br>
=C2=A0 - add grub_relocator32_efi;<br>
=C2=A0 =C2=A0 should it be 2.02 goal?<br></blockquote><div>Only if it&#39;s=
 small=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">
=C2=A0 - agree and add support for ELF relocations;<br>
=C2=A0 =C2=A0 should it be 2.02 goal?<br></blockquote><div>Full ELF relocat=
ions are definitely not for 2.02=C2=A0</div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Does it make sense?<br></blockquote><div>yes=C2=A0</div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
<br>
Daniel<br>
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--001a114534c67d6657052dc95369--

