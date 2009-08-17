Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Md36k-0003Vu-RT
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2009 10:22:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Md36j-0003Uv-5p
	for grub-devel@gnu.org; Mon, 17 Aug 2009 10:22:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Md36e-0003RO-3E
	for grub-devel@gnu.org; Mon, 17 Aug 2009 10:22:44 -0400
Received: from [199.232.76.173] (port=47736 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Md36d-0003R7-RU
	for grub-devel@gnu.org; Mon, 17 Aug 2009 10:22:39 -0400
Received: from rv-out-0708.google.com ([209.85.198.240]:43797)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Md36d-00088o-Fi
	for grub-devel@gnu.org; Mon, 17 Aug 2009 10:22:39 -0400
Received: by rv-out-0708.google.com with SMTP id f25so1119775rvb.6
	for <grub-devel@gnu.org>; Mon, 17 Aug 2009 07:22:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=PyRLIw+jR+cPHooMrcrxccOtxTUh/7ara2I/gcrTtOU=;
	b=wZtxWj+oRaviKRoPfBYF2CH4iZKEgSih5sL7mb2d9J4Ynimuet/Z42Ba5/3nh6nbur
	KYPoW3hAUTBTJBClcFMUKcfgKMPACyb2EFMJwoHn9tk0KDTMDlunzRdzNSUZZM4B04Mm
	DN7hoVCknILn+aYVgfdwqT7U3CjT28/m78+Vc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=d6Z6KtIR5i3b8zjlTaVmlhzoPgi1MHKoyz6xecDDKxYClCAFnzLgv/8h2jrtLKTmYt
	xiJ0IGKfqqikjOHXCgoreqfbIWV0wvcpdNkF0Ei8TBrd4qNeaVHvIk+HOZkSFXwut31o
	fhHXRbloxgJecxpmR8M4SdPVDYQ4iC7/l2vTY=
MIME-Version: 1.0
Received: by 10.140.141.20 with SMTP id o20mr2389559rvd.18.1250518958038; Mon, 
	17 Aug 2009 07:22:38 -0700 (PDT)
In-Reply-To: <d7ead6de0908170622m9051a68k92003112e1278c63@mail.gmail.com>
References: <ca0f59980908160303w22408389u274716602545cba5@mail.gmail.com>
	<d7ead6de0908170622m9051a68k92003112e1278c63@mail.gmail.com>
Date: Mon, 17 Aug 2009 22:22:38 +0800
Message-ID: <ca0f59980908170722n2a9c046n72cdc1ec5fca3357@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] FB driver for OLPC
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 17 Aug 2009 14:22:45 -0000

On Mon, Aug 17, 2009 at 9:22 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> On Sun, Aug 16, 2009 at 12:03 PM, Bean<bean123ch@gmail.com> wrote:
>> Hi,
>>
>> This patch adds fb device for i386-ieee1275 platform, the usage is
>> quite similar to efi fb.
>>
>> BTW, openfirmware platforms reserve too little memory so that gfxterm
>> can't start, I increase the heap size to 8m for now.
>>
>
>>static grub_uint32_t fb_addr;
>>static grub_uint32_t fb_width;
>>static grub_uint32_t fb_height;
>>static grub_uint32_t fb_pitch;
> These values are a duplicate of values found in framebuffer variable

Hi,

These are the global settings detected in check_device, the variables
in framebuffer get zero out in init function.

>
>>static grub_err_t
>>grub_video_ofw_init (void)
>>{
>> check_device ();
> check_device is already called on module init
>>static grub_err_t
>>grub_video_ofw_fini (void)
>>{
>> =A0return grub_video_fb_fini ();
>>}
> You can just set .fini =3D grub_video_fb_fini,
>

Ok.

>> =A0if (((! width) || (width =3D=3D fb_width)) &&
>> =A0 =A0 =A0((! height) || (height =3D=3D fb_height)) &&
>> =A0 =A0 =A0((! depth) || (depth =3D=3D 16)))
>> =A0 =A0{
> Does OLPC support only one resolution? Is it the same for qemu with
> ofw? Or coreboot+ofw?

I suppose it supports other modes, as there are suspicious words like
640x480 in the display device. But as I don't find docs on accessing
them, it's basically guess work and may not be portable.

>> =A0 =A0 =A0framebuffer.mode_info.mode_type =3D GRUB_VIDEO_MODE_TYPE_RGB;
>> =A0 =A0 =A0framebuffer.mode_info.bpp =3D 16;
>> =A0 =A0 =A0framebuffer.mode_info.bytes_per_pixel =3D 2;
>> =A0 =A0 =A0framebuffer.mode_info.number_of_colors =3D 256; /* TODO: fix =
me. */
>> =A0 =A0 =A0framebuffer.mode_info.red_mask_size =3D 5;
>> =A0 =A0 =A0framebuffer.mode_info.red_field_pos =3D 11;
>> =A0 =A0 =A0framebuffer.mode_info.green_mask_size =3D 6;
>> =A0 =A0 =A0framebuffer.mode_info.green_field_pos =3D 5;
>> =A0 =A0 =A0framebuffer.mode_info.blue_mask_size =3D 5;
>> =A0 =A0 =A0framebuffer.mode_info.blue_field_pos =3D 0;
> Can this info be retrieved from OFW instead of being hardcoded?

There seems to be explicit information on this, but there are huge
number of words in the display device, it may be be hidden somewhere.

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


