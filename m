Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MiVQB-00023K-43
	for mharc-grub-devel@gnu.org; Tue, 01 Sep 2009 11:37:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MiVQ7-00021z-9G
	for grub-devel@gnu.org; Tue, 01 Sep 2009 11:37:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MiVQ1-00021H-Ti
	for grub-devel@gnu.org; Tue, 01 Sep 2009 11:37:18 -0400
Received: from [199.232.76.173] (port=45928 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MiVQ1-00021E-Mq
	for grub-devel@gnu.org; Tue, 01 Sep 2009 11:37:13 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:41223)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MiVQ0-0004Er-CZ
	for grub-devel@gnu.org; Tue, 01 Sep 2009 11:37:13 -0400
Received: by bwz22 with SMTP id 22so63624bwz.42
	for <grub-devel@gnu.org>; Tue, 01 Sep 2009 08:37:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=1n4FupcLskQIxZVgXJsLYM38dMeYsGqSssY0ZXNM7uo=;
	b=A/SLbBunMF+hi3g+gICdq6kRurHqOvcp1HK/BCimdHiFlBU5fWj6+wNArTFHpysdtR
	+8x2RyRcIX7XroDMDfUF9f0pc+OtH2LB/1rCZ3z5lNkII5uv2+Q3U5LP61JXNFx5FFrY
	wv/a3JmdCb1Sd6Mta0H+K4aY+0v/0w4k9+TBk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=R1lmBBiE8xRb+Gd3I7JN4jcJxE8oHhVtjcF5y2cJT+GNeHKZ59BdyE8ouCbKNfrS/z
	48tlKDiD5AV/KhFJhJsJiMEDvfsD6+Q4QlXoZu77xOXTGB9TFAVOAGQ3QoYHMRUMhBoX
	2dV1Bjm8yqc3rwUaqHb5mw8cPlczMjGYv/xj4=
MIME-Version: 1.0
Received: by 10.204.153.20 with SMTP id i20mr5657859bkw.126.1251819431112; 
	Tue, 01 Sep 2009 08:37:11 -0700 (PDT)
Date: Tue, 1 Sep 2009 17:37:11 +0200
Message-ID: <d7ead6de0909010837k285d1a88tdee3d999d3cd57e2@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [RFC] Multiboot ammendment: non-VBE video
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
X-List-Received-Date: Tue, 01 Sep 2009 15:37:19 -0000

Hello. I'm implementing video part of multiboot specification.
Currently the only defined interface is for providing VBE info. I
propose following way to set fields if video is non VBE:
vbe_control_info=0xffffffff
When vbe_control_info is set to 0xffffffff all VBE-specific fields are invalid
vbe_mode set to 0xffff
vbe_interface_seg=0xffff
vbe_interface_off=0xffff
vbe_interface_len=0xff
vbe_mode_info points to structure similar to vbe_mode_info but with
all vbe-specific fields set to zero. Remaining (valid) fields are
(full structur is in include/grub/i386/pc/vbe.h)

  grub_uint16_t bytes_per_scan_line;
  grub_uint16_t x_resolution;
  grub_uint16_t y_resolution;
  grub_uint8_t bits_per_pixel;
  grub_uint8_t memory_model;

  grub_uint8_t red_mask_size;
  grub_uint8_t red_field_position;
  grub_uint8_t green_mask_size;
  grub_uint8_t green_field_position;
  grub_uint8_t blue_mask_size;
  grub_uint8_t blue_field_position;
  grub_uint8_t rsvd_mask_size;
  grub_uint8_t rsvd_field_position;
  grub_uint8_t direct_color_mode_info;

  grub_vbe_physptr_t phys_base_addr;

  grub_uint16_t lin_bytes_per_scan_line;
  grub_uint8_t lin_red_mask_size;
  grub_uint8_t lin_red_field_position;
  grub_uint8_t lin_green_mask_size;
  grub_uint8_t lin_green_field_position;
  grub_uint8_t lin_blue_mask_size;
  grub_uint8_t lin_blue_field_position;
  grub_uint8_t lin_rsvd_mask_size;
  grub_uint8_t lin_rsvd_field_position;


-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


