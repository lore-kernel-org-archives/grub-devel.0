Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mu6UB-0001Vh-Me
	for mharc-grub-devel@gnu.org; Sat, 03 Oct 2009 11:25:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mu6U9-0001Tm-M1
	for grub-devel@gnu.org; Sat, 03 Oct 2009 11:25:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mu6U4-0001Pe-Mf
	for grub-devel@gnu.org; Sat, 03 Oct 2009 11:25:24 -0400
Received: from [199.232.76.173] (port=52028 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mu6U4-0001PT-IJ
	for grub-devel@gnu.org; Sat, 03 Oct 2009 11:25:20 -0400
Received: from mail-px0-f202.google.com ([209.85.216.202]:46428)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Mu6U4-0008R5-4z
	for grub-devel@gnu.org; Sat, 03 Oct 2009 11:25:20 -0400
Received: by pxi40 with SMTP id 40so2046345pxi.24
	for <grub-devel@gnu.org>; Sat, 03 Oct 2009 08:25:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=2HFh5dr38IpD7q3hlApoU4w5MXbLw/Ldl0X/5IY65i8=;
	b=ngnEr58nz0pYM96Wt0oGhI58WB+gX2YyXAqTNk3mff5e9GscAbPIFI4qM/ZgiiwK9M
	Nw4qX6btV+KB3Te74fw2YDgp0FNpNTtQecWePQeT3RgPIsFbJiah2vg1ZnffW2YwLJEy
	7vtNeFoxKhmv57gt22h4WJHpQsuL2vTDCDPzc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=UGJt9qaI1lgY673WCC+J2KVKQvNqz/QEn8KoNDM+AozuNBYX0WNea+YT8uuxuAH2U2
	7ipXsKlkYjwvddsy3u6G5KsHJZ7f+xq7nJzfHpEvKwmGOvU/kafvfo9m3KaQR+YERGqa
	4NJ9bCIG7QF3sCI0F+tituTidgv+kzHlITyT4=
MIME-Version: 1.0
Received: by 10.141.19.5 with SMTP id w5mr806793rvi.293.1254583518703; Sat, 03 
	Oct 2009 08:25:18 -0700 (PDT)
In-Reply-To: <a5d587fb0910020342m44cdb682scb245db68d9219f3@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0909301621l77ef1fb5q58ff66caa535a85@mail.gmail.com>
	<ca0f59980909302206o35f79890s6be15dbd3cac9ebc@mail.gmail.com>
	<a5d587fb0910010141v34a7a6edv6b32a9f3a539f5a7@mail.gmail.com>
	<ca0f59980910010217i3276473fk889d9580fc77300a@mail.gmail.com>
	<a5d587fb0910010544k1a808a78x962276c241dedf71@mail.gmail.com>
	<ca0f59980910010633g56139482i7f9f6bf6349ce2e8@mail.gmail.com>
	<a5d587fb0910010753x14bcf8ete9ec36abfc5c5137@mail.gmail.com>
	<ca0f59980910010922gf2e793axe1b27ca85aa2cc19@mail.gmail.com>
	<a5d587fb0910020342m44cdb682scb245db68d9219f3@mail.gmail.com>
Date: Sat, 3 Oct 2009 23:25:18 +0800
Message-ID: <ca0f59980910030825r2dac5e9bydc365f5df4041e4f@mail.gmail.com>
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
X-List-Received-Date: Sat, 03 Oct 2009 15:25:25 -0000

Hi,

Update:

Add auto scrolling support, view port would be adjusted automatically
to show the current node. In the demo, there are five horizontal
widgets, total length exceed that of the screen, using 'N' and 'P' to
navigating between anchors, and you can see the hidden widget would
scroll into view automatically, ESC to exit the demo.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


