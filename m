Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1agnRr-0001qX-Pq
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2016 01:59:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37498)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agnRp-0001qN-CF
	for grub-devel@gnu.org; Fri, 18 Mar 2016 01:59:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agnRo-0003tR-F4
	for grub-devel@gnu.org; Fri, 18 Mar 2016 01:59:45 -0400
Received: from mail-ig0-x22d.google.com ([2607:f8b0:4001:c05::22d]:35632)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agnRo-0003tN-A4
	for grub-devel@gnu.org; Fri, 18 Mar 2016 01:59:44 -0400
Received: by mail-ig0-x22d.google.com with SMTP id vf5so14501087igb.0
	for <grub-devel@gnu.org>; Thu, 17 Mar 2016 22:59:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-transfer-encoding;
	bh=lf7RvS4IRJzntpmmD64DOfmb2Ms0eiyilYVanUpz9cc=;
	b=q+36A64NwenuessiA5jTMokEAAJLdZW1NdDqbAcDdD2lwbOO7eKH6K7Dw6bOZKf6fn
	tcu8wklO0pgT6dq0ZprC7/3c7CY6qePlLFO/ln8srx8AqS1LVKM95HV4d4Dsg8X9RvJK
	ZZdocbt8DlLYi1ysF6ZQonIZq84u5mo/lpr98ZPltWFH6K++Rn6NTIxnyDEUJj3Y5rTg
	NplQlCUlwJ8uEuJkGHJQp3TfowPgfx8GO8vL+25a0prB1/vf1vfbZnULnvDdqnqanTeE
	Gl0MNXgie0W0+wkiaZHVxY06s4t7leqnfHJ+0MXbA1YEuWZyZQ3lsw5kG9RapsglHWkR
	R9KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-transfer-encoding;
	bh=lf7RvS4IRJzntpmmD64DOfmb2Ms0eiyilYVanUpz9cc=;
	b=hgVjuNRg9zEc6jecQdtYg/xyVZEqJHQGMGW/NmKYEvUGBltBXewakISL3NDN/AL3yO
	L2ihrpGotqbAU3Q+/y8jC4zDvB5ckU/cAMmzmSFndIgqDqUn+2KswdONaLjQysmAS4/0
	jiSTHHgkd8h2yK3VmPr02K6njpj7tVYLQ4wH3Oybn4lkufkC3zIffHGMqf328bzc12fs
	LbN6tAaswKSalamUJhEX9LC9tG1xJ3mwTyzrlWNDde19TzPKbyWCv4PijrtGWAOjAKqt
	pv1TMPK5n3nwikdxgzvlB5dKUjim992GyZYKc+OL8psgB6/yy6sve4dvCbAtYUj71AQU
	P0Pw==
X-Gm-Message-State: AD7BkJIwtZwq56xddJ81uAK5rspaiiXajag+5dwMP8EbJrw9+b/oQO2Kba1qN+cO2FR6taYIkIenF4L2aWbd/Q==
MIME-Version: 1.0
X-Received: by 10.50.65.68 with SMTP id v4mr15039152igs.82.1458280783700; Thu,
	17 Mar 2016 22:59:43 -0700 (PDT)
Received: by 10.107.164.38 with HTTP; Thu, 17 Mar 2016 22:59:43 -0700 (PDT)
In-Reply-To: <87egb85q9c.fsf@abhimanyu.i-did-not-set--mail-host-address--so-tickle-me>
References: <1458117324-5685-1-git-send-email-nikunj@linux.vnet.ibm.com>
	<CAA91j0VZ6oc4xjZQ_aP7zF3==TqUsdZtTPC=tJUnidBjsN6u7g@mail.gmail.com>
	<87h9g63ey5.fsf@abhimanyu.in.ibm.com>
	<CAA91j0XWFNL-ZrLOS2PkR0Kmbn=8Nji_Ju-YtzNgkyJZS8eLRg@mail.gmail.com>
	<87a8lxwrw7.fsf@abhimanyu.in.ibm.com>
	<CAA91j0ULT3brzX6uW8pm94eSNru37rdn9nnDpRfEkEj0rSVa_Q@mail.gmail.com>
	<877fh1wmwl.fsf@abhimanyu.in.ibm.com>
	<CAA91j0W_Z6=YpoS15X+8Ws7L4xb+wKW7C1Vd-69XzXPVMmCQFA@mail.gmail.com>
	<871t79wl04.fsf@abhimanyu.in.ibm.com> <56EAFE6C.2080701@gmail.com>
	<87egb85q9c.fsf@abhimanyu.i-did-not-set--mail-host-address--so-tickle-me>
Date: Fri, 18 Mar 2016 08:59:43 +0300
Message-ID: <CAA91j0XSypwjchNxjBjrm9yK0VmjauPLCPxFfVQyVn5SMfGfoQ@mail.gmail.com>
Subject: Re: [PATCH] bootp: set is_def while processing dhcp ack
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Nikunj A Dadhania <nikunj@linux.vnet.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::22d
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
X-List-Received-Date: Fri, 18 Mar 2016 05:59:46 -0000

On Fri, Mar 18, 2016 at 8:06 AM, Nikunj A Dadhania
<nikunj@linux.vnet.ibm.com> wrote:
> Andrei Borzenkov <arvidjaar@gmail.com> writes:
>
>> 17.03.2016 11:45, Nikunj A Dadhania =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>> Andrei Borzenkov <arvidjaar@gmail.com> writes:
>>>
>>>> On Thu, Mar 17, 2016 at 11:04 AM, Nikunj A Dadhania
>>>> <nikunj@linux.vnet.ibm.com> wrote:
>>>>> net_default_interface=3Dofnet_net:dhcp
>>>>> net_default_ip=3D(null)
>>>>> net_default_mac=3D(null)
>>>>> net_default_server=3D10.0.2.2
>>>>> net_ofnet_net_dhcp_boot_file=3Dubuntu-installer/ppc64el/powerpc-ieee1=
275/core.elf
>>>>> net_ofnet_net_dhcp_ip=3D10.0.2.15
>>>>> net_ofnet_net_dhcp_mac=3D52:54:00:12:34:56
>>>>
>>>>
>>>> OK, we probably need to export not only name, but also IP to match
>>>> default case. Could you attach bootp reply packet?
>>>
>>> Attached the pcap file, it has the request as well as the ack.
>>>
>>>> I wonder if anyone ever seen or used net_if_dhcp_server_name variable;
>>>> because net_boot sets interface name to card:dhcp, this actually
>>>> becomes net_card_dhcp_dhcp_server_name. Someone would sure have
>>>> noticed it.
>>>
>>
>> Please test attached patch. It sets net_<card>_dhcp_server_ip variable.
>>
>> We probably need to offer programmatic way to iterate through all cards
>> in CLI. But as long as you have single card with known name it should be
>> OK.
>
> So the variable net_ofnet_net_dhcp_server_ip is set now, although the
> boot does not proceed and bails out.
>

There is misunderstanding. Of course you need to change your script to
actually use this variable. It does not magically set default server.

>
>     net_ofnet_net_dhcp_boot_file=3Dubuntu-installer/ppc64el/powerpc-ieee1=
275/core.elf
>     net_ofnet_net_dhcp_ip=3D10.0.2.15
>     net_ofnet_net_dhcp_mac=3D52:54:00:12:34:56
>     net_ofnet_net_dhcp_server_ip=3D10.0.2.2
>     pager=3D1
>     prefix=3D(ieee1275/disk,msdos2)/grub
>     pxe_default_server=3D
>     root=3Dieee1275/disk,msdos2
>     secondary_locale_dir=3D
>     Loading Linux ...
>     error: no server is specified.
>
> Regards
> Nikunj
>

