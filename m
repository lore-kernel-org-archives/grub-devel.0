Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1agTLy-0005Gg-AS
	for mharc-grub-devel@gnu.org; Thu, 17 Mar 2016 04:32:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37234)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agTLv-0005Fw-Pe
	for grub-devel@gnu.org; Thu, 17 Mar 2016 04:32:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agTLu-0001Ns-W4
	for grub-devel@gnu.org; Thu, 17 Mar 2016 04:32:19 -0400
Received: from mail-io0-x231.google.com ([2607:f8b0:4001:c06::231]:34982)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agTLu-0001Nn-Pd
	for grub-devel@gnu.org; Thu, 17 Mar 2016 04:32:18 -0400
Received: by mail-io0-x231.google.com with SMTP id o5so6206582iod.2
	for <grub-devel@gnu.org>; Thu, 17 Mar 2016 01:32:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=hOfqY0J1UH6DSTTIZrUJkJDjd46Bbmh/OTtE9ikQXj0=;
	b=k5RTOFvCerkPjD7FKW+ubbyokpvez9ZyT6rRIakpy4Mz1i86GJuOzsnOytzKloDpa8
	JljDpTX8rKnlQGuGYNFml3tppWIBiPOoOWsjeYEYidpsLPZ2SS3GMNzqzJ1g6g0axeNT
	y/xcIDNG5vzZrDcCStBtbZ96w1lHxMnRzCjAFXF+9K1N2XZ6iXHGzJk7GJ3BH6lKnWQW
	rV8mrxNPMadIeTEzgruPndeeansJthJ0kgv5un0AAgE8+C+JiLM58KmwRYgLNEPzZE2p
	3RjRUFfWhKTjqGcnpwubC+WlvKDToZEquXyA1MOhBLKMOY7zPxyoWEsLw/PqJgX112bS
	9CXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=hOfqY0J1UH6DSTTIZrUJkJDjd46Bbmh/OTtE9ikQXj0=;
	b=HiCT5cPGyXxrhQQcdtEXM/EY8Vt1kpS1ljzVmw7LAJA7ubN0u8x5y1tPSUBNt5SHP0
	oKi5b2AJIy+ECrSAh+CgpiWA1FAlF+CK1/s8hGC2yXu1jZH0Bfw/BVVOtK+hfBOFJnbW
	ZB+TmZTY5SsdbNe0VbwpM/MfiKL+QhLL7n/WkIFWf2GLZ+hjXpxbhuZpncjwzUmadkQo
	1RpQtaIyZACKLy63rkXVew/ZyEWgHUvnMQOsBglXV0bLQ0zGpk4xHRrX2sWXDsLAB9f7
	CZQg/hE2eCQJPdFKFcTyMYRWsIPF1IKcZhzBeiijwjG7v+5BMkOD5UvuKTefefGDW7R0
	RN+g==
X-Gm-Message-State: AD7BkJJSLiFQLUjyxO6fPqZVscqU09f0aRdkGOdSdh0Un3Gvi1y+psPPOo3YMCBqGAhcQ13PaTN/lCU9GJaz9A==
MIME-Version: 1.0
X-Received: by 10.107.157.70 with SMTP id g67mr7571386ioe.38.1458203538132;
	Thu, 17 Mar 2016 01:32:18 -0700 (PDT)
Received: by 10.107.164.38 with HTTP; Thu, 17 Mar 2016 01:32:18 -0700 (PDT)
In-Reply-To: <877fh1wmwl.fsf@abhimanyu.in.ibm.com>
References: <1458117324-5685-1-git-send-email-nikunj@linux.vnet.ibm.com>
	<CAA91j0VZ6oc4xjZQ_aP7zF3==TqUsdZtTPC=tJUnidBjsN6u7g@mail.gmail.com>
	<87h9g63ey5.fsf@abhimanyu.in.ibm.com>
	<CAA91j0XWFNL-ZrLOS2PkR0Kmbn=8Nji_Ju-YtzNgkyJZS8eLRg@mail.gmail.com>
	<87a8lxwrw7.fsf@abhimanyu.in.ibm.com>
	<CAA91j0ULT3brzX6uW8pm94eSNru37rdn9nnDpRfEkEj0rSVa_Q@mail.gmail.com>
	<877fh1wmwl.fsf@abhimanyu.in.ibm.com>
Date: Thu, 17 Mar 2016 11:32:18 +0300
Message-ID: <CAA91j0W_Z6=YpoS15X+8Ws7L4xb+wKW7C1Vd-69XzXPVMmCQFA@mail.gmail.com>
Subject: Re: [PATCH] bootp: set is_def while processing dhcp ack
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Nikunj A Dadhania <nikunj@linux.vnet.ibm.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::231
Cc: The development of GNU GRUB <grub-devel@gnu.org>, mpe@ellerman.id.au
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
X-List-Received-Date: Thu, 17 Mar 2016 08:32:20 -0000

On Thu, Mar 17, 2016 at 11:04 AM, Nikunj A Dadhania
<nikunj@linux.vnet.ibm.com> wrote:
> net_default_interface=ofnet_net:dhcp
> net_default_ip=(null)
> net_default_mac=(null)
> net_default_server=10.0.2.2
> net_ofnet_net_dhcp_boot_file=ubuntu-installer/ppc64el/powerpc-ieee1275/core.elf
> net_ofnet_net_dhcp_ip=10.0.2.15
> net_ofnet_net_dhcp_mac=52:54:00:12:34:56


OK, we probably need to export not only name, but also IP to match
default case. Could you attach bootp reply packet?

I wonder if anyone ever seen or used net_if_dhcp_server_name variable;
because net_boot sets interface name to card:dhcp, this actually
becomes net_card_dhcp_dhcp_server_name. Someone would sure have
noticed it.

