Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MqXUK-0000Et-8E
	for mharc-grub-devel@gnu.org; Wed, 23 Sep 2009 15:26:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MqXUI-0000Dz-GA
	for grub-devel@gnu.org; Wed, 23 Sep 2009 15:26:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MqXUE-0000CU-Qr
	for grub-devel@gnu.org; Wed, 23 Sep 2009 15:26:50 -0400
Received: from [199.232.76.173] (port=48636 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MqXUE-0000CO-Ix
	for grub-devel@gnu.org; Wed, 23 Sep 2009 15:26:46 -0400
Received: from mail-pz0-f183.google.com ([209.85.222.183]:39617)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MqXUE-0003Zq-9s
	for grub-devel@gnu.org; Wed, 23 Sep 2009 15:26:46 -0400
Received: by pzk13 with SMTP id 13so817017pzk.25
	for <grub-devel@gnu.org>; Wed, 23 Sep 2009 12:26:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=KsWDPZ1DoCEFODSO/WaT+SyDuCgP/4dU5ZNJ+AbSiz4=;
	b=cs2dmv4o1XbszyZhEUNSaVkT/u2GIhiucMGlSJOqhKezfOg+AvFJn74KPUJqCMl5rR
	5O0qQ7kehxEM9lGm7lsyG3uhwlv9VBGN0cB93jXomWWvMrm3NC1RFxaAA2wEdz+xNiBm
	P8G3SiA2HmqmJuNx1+7+jcn1BAUT47ZM1WY5w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=G666SndfTwtDD/hmM4U20JdviwDsjXG0zrhF9xg/0N4IIs/QvzLB9h5fOEU0sbZMDT
	f/xUfTCNCNgGo2kCPopr40rdLN0vlJtLkml3qhZLmBPQkvlgqrmOkvX7D7+5wiz1CIg5
	E1xzDASRo5+2BDNZZUUu302Sq4CtcBDWn20Ec=
MIME-Version: 1.0
Received: by 10.140.148.19 with SMTP id v19mr163238rvd.261.1253734004338; Wed, 
	23 Sep 2009 12:26:44 -0700 (PDT)
In-Reply-To: <ca0f59980909231010w228b2265i49551c27ff8f3398@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0909190738u2846ae42t3e08d8d9ce24056f@mail.gmail.com>
	<ca0f59980909191348g35d4887en849fc79c1bd26285@mail.gmail.com>
	<a5d587fb0909200130q5bd77617ida6078a85a50d44f@mail.gmail.com>
	<ca0f59980909201117h220b9d72r5af31d4d3c5ab51b@mail.gmail.com>
	<a5d587fb0909210216l4d8ba41fi50fa625ba302e647@mail.gmail.com>
	<ca0f59980909210756g2466b73dide0f97edd550af01@mail.gmail.com>
	<a5d587fb0909230429i39ffb68fl3b5eb6630a83c4ee@mail.gmail.com>
	<ca0f59980909230511h6c44eec4p63ccebab5e6dd84c@mail.gmail.com>
	<ca0f59980909231010w228b2265i49551c27ff8f3398@mail.gmail.com>
Date: Thu, 24 Sep 2009 03:26:44 +0800
Message-ID: <ca0f59980909231226i359ae036m9ed9d83e62f2071c@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Wed, 23 Sep 2009 19:26:50 -0000

Hi,

Update:
Add label widget
Simple layout manager for panel widget.

The resource file for new demo is uploaded at:
http://grub4dos.sourceforge.net/menu.zip

Here is the theme file for new demo:

screen
{
  panel
  {
    x = "5"
    y = "5"

    top_left = "/menu/menu_tl.png,,black/cyan/#0x250F"
    top = "/menu/menu_t.png,tiling,black/cyan/#0x2501"
    top_right = "/menu/menu_tr.png,,black/cyan/#0x2513"
    left = "/menu/menu_l.png,tiling,black/cyan/#0x2503"
    right = "/menu/menu_r.png,tiling,black/cyan/#0x2503"
    bottom_left = "/menu/menu_bl.png,,black/cyan/#0x2517"
    bottom = "/menu/menu_b.png,tiling,black/cyan/#0x2501"
    bottom_right = "/menu/menu_br.png,tiling,black/cyan/#0x251B"

    background = "/menu/back.png,,#808080/cyan"

    label
    {
      color = "black/cyan"
      image = "/menu/debian.png,,blue"
      title = "Hello Debian"
      spacing = 1
    }
    label
    {
      color = "yellow/cyan"
      image = "/menu/ubuntu.png,,blue"
      title = "Hello Ubuntui (long)"
      spacing = 1
    }
    label
    {
      color = "blue/cyan"
      image = "/menu/gentoo.png,,blue"
      title = "Hello Gentoo"
      spacing = 1
    }
  }
}

The x/y/width/height property is not set in label widget, they'll be
calculated automatically by panel. The width/height property of panel
is also skipped, which means using the minimum width/height that
contains child widgets.

The full properties of these widgets are:

screen:
background - background image

panel:
background - background image
top_left. top, top_right, left, right, bottom_left, bottom,
bottom_right - image for borders

label
font - font name
color - font color
image - icon image
title - title text
spacing - space between image and title

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


