Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MtIUp-0006Kc-BB
	for mharc-grub-devel@gnu.org; Thu, 01 Oct 2009 06:02:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MtIUl-0006F5-AS
	for grub-devel@gnu.org; Thu, 01 Oct 2009 06:02:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MtIUf-00069G-UY
	for grub-devel@gnu.org; Thu, 01 Oct 2009 06:02:42 -0400
Received: from [199.232.76.173] (port=51604 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MtIUe-000693-Ni
	for grub-devel@gnu.org; Thu, 01 Oct 2009 06:02:37 -0400
Received: from mail-pz0-f175.google.com ([209.85.222.175]:41213)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MtIUe-0000ql-0d
	for grub-devel@gnu.org; Thu, 01 Oct 2009 06:02:36 -0400
Received: by pzk5 with SMTP id 5so4824180pzk.18
	for <grub-devel@gnu.org>; Thu, 01 Oct 2009 03:02:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=U2OL7X3VmP6mRIl+CeJVXFW6HhpMHYJTjv7yv2K9DCA=;
	b=dC22Mpimhu2zLx42zZZnuw/1V3VlA+iy4p1oS1bnHTAAdvi+gI3hNL6r0TUhpiEwxs
	mnvkoMkK/fK8DGORtOXcjxv9j1CDPMAahptywyEOEfiPhC9DqYO6IKPfmMRfU2XhFGkI
	FpVPonVSqNs1keMQJTdWn+WA1FDZwe/VI7Rd8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=O1jSHlwaO4/yFdaE3/SlYXMgO2MNs4O5LD+37NAcpdGEzWxbmW4JX0Qa/pPcrt2C+c
	0b8yr7r3oyaJLBH78FfBhQEiHt1eVra6BdcydefvfBdYSn2lSP3gXCrStImrTpbH1Wpq
	zyScsoFtFfeu7NHo2/VT/U9Rw+jUYLWXy1Ag4=
MIME-Version: 1.0
Received: by 10.140.162.20 with SMTP id k20mr76454rve.255.1254391355049; Thu, 
	01 Oct 2009 03:02:35 -0700 (PDT)
In-Reply-To: <ca0f59980910010217i3276473fk889d9580fc77300a@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980909272048m75ac1deen9d000fad5604c27d@mail.gmail.com>
	<a5d587fb0909280247r4ed44414r986e17fd96bb1364@mail.gmail.com>
	<ca0f59980909280348y207d0189kff39fc4b17082174@mail.gmail.com>
	<a5d587fb0909280444we46272ax6630584ed61152e3@mail.gmail.com>
	<ca0f59980909301252m4328f41bueac024c1a232f3bb@mail.gmail.com>
	<a5d587fb0909301621l77ef1fb5q58ff66caa535a85@mail.gmail.com>
	<ca0f59980909302206o35f79890s6be15dbd3cac9ebc@mail.gmail.com>
	<a5d587fb0910010141v34a7a6edv6b32a9f3a539f5a7@mail.gmail.com>
	<ca0f59980910010217i3276473fk889d9580fc77300a@mail.gmail.com>
Date: Thu, 1 Oct 2009 18:02:34 +0800
Message-ID: <ca0f59980910010302o5743f8d2uea9eb7abae6464f0@mail.gmail.com>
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
X-List-Received-Date: Thu, 01 Oct 2009 10:02:44 -0000

Hi,

Update:

New properties for the layout manager:

The previous version uses the simplified align and space property, but
this is not enough for complete control, now it goes back to the
previous four property valign, halign, vspace and hspace.

Add extend property, if the children have different width/height, the
menu looks a little awkward. When extend property is set, the
width/height of children is the maximum value.

Add min_width/max_width/min_height/max_height, it's used to limit the
width/height calculated from children widgets. Width/Height set
directly using property is not affected by these.

When some of the margin property are not set, it's position is
controlled by the parent alignment properties, for example, we can
generate a OSX like dock with something like this:

screen {
halign = center

  panel {
    background = ",,blue,#32:,,green,#32"
    direction = left_to_right
    margin_bottom = 0
    hspace = 10/0
    vspace = 10/0

    image {
      image = "/menu/ubuntu.png"
    }

    image {
      image = "/menu/debian.png"
    }

    image {
      image = "/menu/gentoo.png"
    }
  }
}

As panel only sets margin_bottom, it's x coordination can be set by screen.

Now support four direction: left_to_right, right_to_left,
top_to_bottom and bottom_to_top.

The layout control function is moved from coreui.c to widget.c, now
all container widget would inherit the layout manager automatically.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


