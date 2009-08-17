Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Md2A6-0004CZ-PQ
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2009 09:22:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Md2A4-0004Bg-AC
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:22:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Md29z-00049w-RA
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:22:07 -0400
Received: from [199.232.76.173] (port=51645 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Md29z-00049l-FM
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:22:03 -0400
Received: from mail-bw0-f218.google.com ([209.85.218.218]:55487)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Md29y-0006op-RK
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:22:03 -0400
Received: by bwz18 with SMTP id 18so2189588bwz.31
	for <grub-devel@gnu.org>; Mon, 17 Aug 2009 06:22:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=RHpuqrVamskOJ9tG6/79Lvdw3cz/k+CXuujDORMHTto=;
	b=CFVgZmJA5eBKLxOKxeB9XzDR57/UuK+Q/vBL8c38IDPQ0SJWXd4gAblDC5mz/goD66
	2iBQZTcst+cR9JE4TpJzu67Zs+xk5Wewyw790FKhTVVE7i10UoXoemb854m0NJMBZtqc
	NZCqKn5XapG0kXp2VEx3oOXXjY/nIDHjqbMB8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=JVkXHFYwRQNKiQfKu/HpPTHVGwaw20yCCzJawSnoFyHa61f3FB5LzMmbcoYwhpQa+u
	Ig1yaUqj9vGa7n15/sgNzcvvEMQVfDjhjVApKzP5mAqIdpPUMUtKXbzMzH6BBVfTM+q3
	ePJYv83Ng7rr8mkhTpc7LCTWu8hlZkSSZhL0w=
MIME-Version: 1.0
Received: by 10.204.30.195 with SMTP id v3mr2689826bkc.46.1250515321838; Mon, 
	17 Aug 2009 06:22:01 -0700 (PDT)
In-Reply-To: <ca0f59980908160303w22408389u274716602545cba5@mail.gmail.com>
References: <ca0f59980908160303w22408389u274716602545cba5@mail.gmail.com>
Date: Mon, 17 Aug 2009 15:22:01 +0200
Message-ID: <d7ead6de0908170622m9051a68k92003112e1278c63@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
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
X-List-Received-Date: Mon, 17 Aug 2009 13:22:08 -0000

On Sun, Aug 16, 2009 at 12:03 PM, Bean<bean123ch@gmail.com> wrote:
> Hi,
>
> This patch adds fb device for i386-ieee1275 platform, the usage is
> quite similar to efi fb.
>
> BTW, openfirmware platforms reserve too little memory so that gfxterm
> can't start, I increase the heap size to 8m for now.
>

>static grub_uint32_t fb_addr;
>static grub_uint32_t fb_width;
>static grub_uint32_t fb_height;
>static grub_uint32_t fb_pitch;
These values are a duplicate of values found in framebuffer variable

>static grub_err_t
>grub_video_ofw_init (void)
>{
> check_device ();
check_device is already called on module init
>static grub_err_t
>grub_video_ofw_fini (void)
>{
>  return grub_video_fb_fini ();
>}
You can just set .fini = grub_video_fb_fini,

>  if (((! width) || (width == fb_width)) &&
>      ((! height) || (height == fb_height)) &&
>      ((! depth) || (depth == 16)))
>    {
Does OLPC support only one resolution? Is it the same for qemu with
ofw? Or coreboot+ofw?
>      framebuffer.mode_info.mode_type = GRUB_VIDEO_MODE_TYPE_RGB;
>      framebuffer.mode_info.bpp = 16;
>      framebuffer.mode_info.bytes_per_pixel = 2;
>      framebuffer.mode_info.number_of_colors = 256; /* TODO: fix me. */
>      framebuffer.mode_info.red_mask_size = 5;
>      framebuffer.mode_info.red_field_pos = 11;
>      framebuffer.mode_info.green_mask_size = 6;
>      framebuffer.mode_info.green_field_pos = 5;
>      framebuffer.mode_info.blue_mask_size = 5;
>      framebuffer.mode_info.blue_field_pos = 0;
Can this info be retrieved from OFW instead of being hardcoded?
> --
> Bean
>
> gitgrub home: http://github.com/grub/grub/
> my fork page: http://github.com/bean123/grub/
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


