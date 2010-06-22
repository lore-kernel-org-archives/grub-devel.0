Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OR34M-00024q-Tz
	for mharc-grub-devel@gnu.org; Tue, 22 Jun 2010 08:59:14 -0400
Received: from [140.186.70.92] (port=50418 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OR34I-00022l-KO
	for grub-devel@gnu.org; Tue, 22 Jun 2010 08:59:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1OR34C-000437-Tf
	for grub-devel@gnu.org; Tue, 22 Jun 2010 08:59:10 -0400
Received: from mail-gx0-f169.google.com ([209.85.161.169]:59057)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1OR34C-00042j-RU
	for grub-devel@gnu.org; Tue, 22 Jun 2010 08:59:04 -0400
Received: by gxk5 with SMTP id 5so142411gxk.0
	for <grub-devel@gnu.org>; Tue, 22 Jun 2010 05:59:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=zYnIne2QWj2hFD5Lb4msNfW8Jew7F2V4XGAdSLcCcJM=;
	b=LB1CUj038zNV2fy7lseMB3fOeM5rZ45WswX99dboDlN5eBj5I0vyqmU5L5ho0HUYUZ
	XFtdC+BODFXxOH8jCb8rirz5TIeepHqIjC2pdlHVDlh+9+3L544973VsEYYnOeQAbVDS
	Y9cGtY1D5sG+T924vuIWdRKFsR/CZV8tMTob4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=SvSvG+Hx9GGVGMZ0XSDR3iUKspYuZrRpYQfAs7jYUOx8N/8Wjb+Qro9I4drHU8HdIA
	zXh5hW+gmyvjl4vkBYWWTq/wRXGy1lUNK/YVkxZwara/2/U3c6aAEmv+L9CA5usRqZXS
	fubbx07vmJuxySdjUyIbPRiloCIBTQjJXxHPE=
MIME-Version: 1.0
Received: by 10.224.88.25 with SMTP id y25mr4214704qal.226.1277211541606; Tue, 
	22 Jun 2010 05:59:01 -0700 (PDT)
Received: by 10.220.166.194 with HTTP; Tue, 22 Jun 2010 05:59:01 -0700 (PDT)
In-Reply-To: <alpine.GSO.2.00.1006211921040.318951@oretfbsg.ybpny>
References: <alpine.GSO.2.00.1006211921040.318951@oretfbsg.ybpny>
Date: Tue, 22 Jun 2010 07:59:01 -0500
Message-ID: <AANLkTin8meATcxFCLAqq41UvQ3i2OUXUoAfLSC7Tk88e@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Bug in multiboot_mbi2.c
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 22 Jun 2010 12:59:12 -0000

What, you want to control color channels independently?  Aren't
monochromatic amber displays good enough any more?

:)

On Mon, Jun 21, 2010 at 9:22 PM, Seth Goldberg <seth.goldberg@oracle.com> w=
rote:
>
> =C2=A0The code that constructs the framebuffer info has a nasty bug where=
 the
> field position and mask size for red are set to the GREEN values:
>
> =C2=A0 =C2=A0 =C2=A0tag->common.framebuffer_type =3D MULTIBOOT_FRAMEBUFFE=
R_TYPE_RGB;
> =C2=A0 =C2=A0 =C2=A0tag->common.framebuffer_type =3D MULTIBOOT_FRAMEBUFFE=
R_TYPE_RGB;
> --> =C2=A0 tag->framebuffer_red_field_position =3D mode_info.green_field_=
pos;
> --> =C2=A0 tag->framebuffer_red_mask_size =3D mode_info.green_mask_size;
> =C2=A0 =C2=A0 =C2=A0tag->framebuffer_green_field_position =3D mode_info.g=
reen_field_pos;
> =C2=A0 =C2=A0 =C2=A0tag->framebuffer_green_mask_size =3D mode_info.green_=
mask_size;
> =C2=A0 =C2=A0 =C2=A0tag->framebuffer_blue_field_position =3D mode_info.bl=
ue_field_pos;
> =C2=A0 =C2=A0 =C2=A0tag->framebuffer_blue_mask_size =3D mode_info.blue_ma=
sk_size;
>
>
> =C2=A0--S
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

