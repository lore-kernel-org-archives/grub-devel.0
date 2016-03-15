Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1afrOg-0002Rw-4s
	for mharc-grub-devel@gnu.org; Tue, 15 Mar 2016 12:00:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53083)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afrOd-0002NC-CB
	for grub-devel@gnu.org; Tue, 15 Mar 2016 12:00:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afrOc-0000GH-El
	for grub-devel@gnu.org; Tue, 15 Mar 2016 12:00:35 -0400
Received: from mail-wm0-x242.google.com ([2a00:1450:400c:c09::242]:35235)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afrOc-0000FZ-4r
	for grub-devel@gnu.org; Tue, 15 Mar 2016 12:00:34 -0400
Received: by mail-wm0-x242.google.com with SMTP id n205so4258155wmf.2
	for <grub-devel@gnu.org>; Tue, 15 Mar 2016 09:00:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=k+0yQWwGyUwezZQqCuYeJZ68mOSWS9dLkqAP6vN8hCg=;
	b=Ca/mDXUlewq9hQ+FtFFiqtoSfLJppWnv4gcP+gt4ylVExFPaw/YQqvN/4UyfHoM+WP
	uZjswDpyAgrrHgg6skMkK49X8xYQXB0+PBjYBCpV6e1UQA/R3wwCaFG9h08dnbEt9v8e
	N+brFsRN1Z8tUX7tSmpivdAxpfVhzvBcoZVXoLcisscztcFK8bvoHW5cPbi8oo0PYcDX
	Rpn+ryv5oywSrdksUxokzvvpqRf1FnDfV4IZbFeoYtT/gJrpULl8pARhRUe5Of8POOCg
	Okvs5168hglwjsKlWk5yTfItqRIv3toC0upmBbU3PCFtJ/rLVEWtB/OCp8D8fQwj0vJ7
	971w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=k+0yQWwGyUwezZQqCuYeJZ68mOSWS9dLkqAP6vN8hCg=;
	b=FHSURElS5zUfdWmYwyjdLMbbHEBGGOI6wEudGe/AJcoI6OCdjE94cc8MwKylQstrnZ
	MHJPn8gIbq4a91CPbs1uiHLeK4Ph2B5Obzfj1KKfefndVRABcpqjANQxAVRJsH/mXUq6
	Fc+5fQsO6SlVPwr7Z3ZngJX8MBML/DdGVo4x/kVNZXzSLWy9VKuz6YGkCgZX2QIPWG8d
	W4Nd6k1i/5wXPDjzSrRaEvqWEGWBL98ork8ll5rmUCGonFBtnnqcixezT3JRkRhJ/Ad3
	K6Y2lGp3ioC40E7+Rb50UNhlw8DLCSk9uNvQ9li005fssgjMkQvOnGtWGCEyucFBcnUf
	DtzQ==
X-Gm-Message-State: AD7BkJKZMA0I9/aFGggXP6uTOsn8GP5kshdqRDwfkZPq8JVsEn5FIhCaVW/UWnJ0FRNwJtN/4+8a/2rYKnOSGw==
MIME-Version: 1.0
X-Received: by 10.194.249.42 with SMTP id yr10mr31032830wjc.12.1458057633116; 
	Tue, 15 Mar 2016 09:00:33 -0700 (PDT)
Received: by 10.28.22.211 with HTTP; Tue, 15 Mar 2016 09:00:33 -0700 (PDT)
In-Reply-To: <1458055562-24950-2-git-send-email-daniel.kiper@oracle.com>
References: <1458055562-24950-1-git-send-email-daniel.kiper@oracle.com>
	<1458055562-24950-2-git-send-email-daniel.kiper@oracle.com>
Date: Tue, 15 Mar 2016 17:00:33 +0100
Message-ID: <CAEaD8JO23MkxBVF7ZqL8pDDz_85Nof1kbMo-RtxMam8S2KOeOg@mail.gmail.com>
Subject: Re: [GRUB2 PATCH v4 1/4] i386/relocator: Add grub_relocator64_efi
	relocator
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary=001a11c2870648c026052e187f23
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::242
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
X-List-Received-Date: Tue, 15 Mar 2016 16:00:36 -0000

--001a11c2870648c026052e187f23
Content-Type: text/plain; charset=UTF-8

Other than 2 typos (inline). Looks good. Let's give it a day if somebody
wants to object, then I'll commit it

>
>         movq    %rax, %rsp
>
> +       /*
> +        * Here is grub_relocator64_efi_start() entry point.
> +        * Following code is shared between grub_relocator64_efi_start()
> +        * and grub_relocator64_start().
> +        *
> +        * Think twice before changing anything below!!!
> +        */
>
above?

> +       /* Here grub_relocator64_efi_start() ends. Ufff... */
> +VARIABLE(grub_relocator64_efi_end)
> +
>
Probably without _start. Comment probably applies even more here than above.
 Are you ok with me moving ends to the same place when comitting?  This
would make the code less error-prone.


-- 
Regards
Vladimir 'phcoder' Serbinenko

--001a11c2870648c026052e187f23
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Other than 2 typos (inline). Looks good. Let&#39;s give it a day if somebod=
y wants to object, then I&#39;ll commit it<br><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
"><br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 movq=C2=A0 =C2=A0 %rax, %rsp<br>
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/*<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 * Here is grub_relocator64_efi_start() entry p=
oint.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 * Following code is shared between grub_reloca=
tor64_efi_start()<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 * and grub_relocator64_start().<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 *<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 * Think twice before changing anything below!!=
!<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br></blockquote><div>above?=C2=A0</div><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #c=
cc solid;padding-left:1ex">+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Here grub_relocat=
or64_efi_start() ends. Ufff... */<br>
+VARIABLE(grub_relocator64_efi_end)<br>
+<br></blockquote><div>Probably without _start. Comment probably applies ev=
en more here than above.</div><div>=C2=A0Are you ok with me moving ends to =
the same place when comitting?=C2=A0 This would make the code less error-pr=
one.</div><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<b=
r><br>

--001a11c2870648c026052e187f23--

