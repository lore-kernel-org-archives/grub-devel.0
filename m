Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1agmcW-0004Fv-Gy
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2016 01:06:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58710)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nikunj@linux.vnet.ibm.com>) id 1agmcU-0004FP-3p
	for grub-devel@gnu.org; Fri, 18 Mar 2016 01:06:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nikunj@linux.vnet.ibm.com>) id 1agmcP-00083F-2s
	for grub-devel@gnu.org; Fri, 18 Mar 2016 01:06:42 -0400
Received: from e28smtp01.in.ibm.com ([125.16.236.1]:51593)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nikunj@linux.vnet.ibm.com>) id 1agmcO-000836-Dq
	for grub-devel@gnu.org; Fri, 18 Mar 2016 01:06:37 -0400
Received: from localhost
	by e28smtp01.in.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use
	Only! Violators will be prosecuted
	for <grub-devel@gnu.org> from <nikunj@linux.vnet.ibm.com>;
	Fri, 18 Mar 2016 10:36:32 +0530
Received: from d28relay01.in.ibm.com (9.184.220.58)
	by e28smtp01.in.ibm.com (192.168.1.131) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Fri, 18 Mar 2016 10:36:31 +0530
X-IBM-Helo: d28relay01.in.ibm.com
X-IBM-MailFrom: nikunj@linux.vnet.ibm.com
X-IBM-RcptTo: grub-devel@gnu.org
Received: from d28av02.in.ibm.com (d28av02.in.ibm.com [9.184.220.64])
	by d28relay01.in.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
	u2I56TCj36044858
	for <grub-devel@gnu.org>; Fri, 18 Mar 2016 10:36:30 +0530
Received: from d28av02.in.ibm.com (localhost [127.0.0.1])
	by d28av02.in.ibm.com (8.14.4/8.14.4/NCO v10.0 AVout) with ESMTP id
	u2I56R6J031162
	for <grub-devel@gnu.org>; Fri, 18 Mar 2016 10:36:29 +0530
Received: from abhimanyu.vnet.linux.ibm.com ([9.79.217.188])
	by d28av02.in.ibm.com (8.14.4/8.14.4/NCO v10.0 AVin) with ESMTP id
	u2I56Pb4030975; Fri, 18 Mar 2016 10:36:26 +0530
From: Nikunj A Dadhania <nikunj@linux.vnet.ibm.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: [PATCH] bootp: set is_def while processing dhcp ack
In-Reply-To: <56EAFE6C.2080701@gmail.com>
References: <1458117324-5685-1-git-send-email-nikunj@linux.vnet.ibm.com>
	<CAA91j0VZ6oc4xjZQ_aP7zF3==TqUsdZtTPC=tJUnidBjsN6u7g@mail.gmail.com>
	<87h9g63ey5.fsf@abhimanyu.in.ibm.com>
	<CAA91j0XWFNL-ZrLOS2PkR0Kmbn=8Nji_Ju-YtzNgkyJZS8eLRg@mail.gmail.com>
	<87a8lxwrw7.fsf@abhimanyu.in.ibm.com>
	<CAA91j0ULT3brzX6uW8pm94eSNru37rdn9nnDpRfEkEj0rSVa_Q@mail.gmail.com>
	<877fh1wmwl.fsf@abhimanyu.in.ibm.com>
	<CAA91j0W_Z6=YpoS15X+8Ws7L4xb+wKW7C1Vd-69XzXPVMmCQFA@mail.gmail.com>
	<871t79wl04.fsf@abhimanyu.in.ibm.com> <56EAFE6C.2080701@gmail.com>
User-Agent: Notmuch/0.21 (http://notmuchmail.org) Emacs/24.5.1
	(x86_64-redhat-linux-gnu)
Date: Fri, 18 Mar 2016 10:36:23 +0530
Message-ID: <87egb85q9c.fsf@abhimanyu.i-did-not-set--mail-host-address--so-tickle-me>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-TM-AS-MML: disable
x-cbid: 16031805-4790-0000-0000-00000E1F14E1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 125.16.236.1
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
X-List-Received-Date: Fri, 18 Mar 2016 05:06:43 -0000

Andrei Borzenkov <arvidjaar@gmail.com> writes:

> 17.03.2016 11:45, Nikunj A Dadhania =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> Andrei Borzenkov <arvidjaar@gmail.com> writes:
>>=20
>>> On Thu, Mar 17, 2016 at 11:04 AM, Nikunj A Dadhania
>>> <nikunj@linux.vnet.ibm.com> wrote:
>>>> net_default_interface=3Dofnet_net:dhcp
>>>> net_default_ip=3D(null)
>>>> net_default_mac=3D(null)
>>>> net_default_server=3D10.0.2.2
>>>> net_ofnet_net_dhcp_boot_file=3Dubuntu-installer/ppc64el/powerpc-ieee12=
75/core.elf
>>>> net_ofnet_net_dhcp_ip=3D10.0.2.15
>>>> net_ofnet_net_dhcp_mac=3D52:54:00:12:34:56
>>>
>>>
>>> OK, we probably need to export not only name, but also IP to match
>>> default case. Could you attach bootp reply packet?
>>=20
>> Attached the pcap file, it has the request as well as the ack.
>>=20
>>> I wonder if anyone ever seen or used net_if_dhcp_server_name variable;
>>> because net_boot sets interface name to card:dhcp, this actually
>>> becomes net_card_dhcp_dhcp_server_name. Someone would sure have
>>> noticed it.
>>=20
>
> Please test attached patch. It sets net_<card>_dhcp_server_ip variable.
>
> We probably need to offer programmatic way to iterate through all cards
> in CLI. But as long as you have single card with known name it should be
> OK.

So the variable net_ofnet_net_dhcp_server_ip is set now, although the
boot does not proceed and bails out.


    net_ofnet_net_dhcp_boot_file=3Dubuntu-installer/ppc64el/powerpc-ieee127=
5/core.elf
    net_ofnet_net_dhcp_ip=3D10.0.2.15
    net_ofnet_net_dhcp_mac=3D52:54:00:12:34:56
    net_ofnet_net_dhcp_server_ip=3D10.0.2.2
    pager=3D1
    prefix=3D(ieee1275/disk,msdos2)/grub
    pxe_default_server=3D
    root=3Dieee1275/disk,msdos2
    secondary_locale_dir=3D
    Loading Linux ...
    error: no server is specified.

Regards
Nikunj


