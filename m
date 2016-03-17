Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1agTa7-0001o9-A8
	for mharc-grub-devel@gnu.org; Thu, 17 Mar 2016 04:46:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40862)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nikunj@linux.vnet.ibm.com>) id 1agTa5-0001lK-82
	for grub-devel@gnu.org; Thu, 17 Mar 2016 04:46:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nikunj@linux.vnet.ibm.com>) id 1agTa0-0005n0-QP
	for grub-devel@gnu.org; Thu, 17 Mar 2016 04:46:57 -0400
Received: from e23smtp04.au.ibm.com ([202.81.31.146]:44240)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nikunj@linux.vnet.ibm.com>) id 1agTa0-0005m7-83
	for grub-devel@gnu.org; Thu, 17 Mar 2016 04:46:52 -0400
Received: from localhost
	by e23smtp04.au.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use
	Only! Violators will be prosecuted
	for <grub-devel@gnu.org> from <nikunj@linux.vnet.ibm.com>;
	Thu, 17 Mar 2016 18:46:46 +1000
Received: from d23dlp03.au.ibm.com (202.81.31.214)
	by e23smtp04.au.ibm.com (202.81.31.210) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Thu, 17 Mar 2016 18:46:45 +1000
X-IBM-Helo: d23dlp03.au.ibm.com
X-IBM-MailFrom: nikunj@linux.vnet.ibm.com
X-IBM-RcptTo: grub-devel@gnu.org
Received: from d23relay09.au.ibm.com (d23relay09.au.ibm.com [9.185.63.181])
	by d23dlp03.au.ibm.com (Postfix) with ESMTP id D53D03578056
	for <grub-devel@gnu.org>; Thu, 17 Mar 2016 19:46:32 +1100 (EST)
Received: from d23av01.au.ibm.com (d23av01.au.ibm.com [9.190.234.96])
	by d23relay09.au.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
	u2H8kNC665077266
	for <grub-devel@gnu.org>; Thu, 17 Mar 2016 19:46:32 +1100
Received: from d23av01.au.ibm.com (localhost [127.0.0.1])
	by d23av01.au.ibm.com (8.14.4/8.14.4/NCO v10.0 AVout) with ESMTP id
	u2H8jwSI017033
	for <grub-devel@gnu.org>; Thu, 17 Mar 2016 19:45:58 +1100
Received: from abhimanyu.in.ibm.com.vnet.linux.ibm.com (abhimanyu.in.ibm.com
	[9.124.35.92] (may be forged))
	by d23av01.au.ibm.com (8.14.4/8.14.4/NCO v10.0 AVin) with ESMTP id
	u2H8jtib016166
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=NO); Thu, 17 Mar 2016 19:45:56 +1100
From: Nikunj A Dadhania <nikunj@linux.vnet.ibm.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: [PATCH] bootp: set is_def while processing dhcp ack
In-Reply-To: <CAA91j0W_Z6=YpoS15X+8Ws7L4xb+wKW7C1Vd-69XzXPVMmCQFA@mail.gmail.com>
References: <1458117324-5685-1-git-send-email-nikunj@linux.vnet.ibm.com>
	<CAA91j0VZ6oc4xjZQ_aP7zF3==TqUsdZtTPC=tJUnidBjsN6u7g@mail.gmail.com>
	<87h9g63ey5.fsf@abhimanyu.in.ibm.com>
	<CAA91j0XWFNL-ZrLOS2PkR0Kmbn=8Nji_Ju-YtzNgkyJZS8eLRg@mail.gmail.com>
	<87a8lxwrw7.fsf@abhimanyu.in.ibm.com>
	<CAA91j0ULT3brzX6uW8pm94eSNru37rdn9nnDpRfEkEj0rSVa_Q@mail.gmail.com>
	<877fh1wmwl.fsf@abhimanyu.in.ibm.com>
	<CAA91j0W_Z6=YpoS15X+8Ws7L4xb+wKW7C1Vd-69XzXPVMmCQFA@mail.gmail.com>
User-Agent: Notmuch/0.21 (http://notmuchmail.org) Emacs/24.5.1
	(x86_64-redhat-linux-gnu)
Date: Thu, 17 Mar 2016 14:15:31 +0530
Message-ID: <871t79wl04.fsf@abhimanyu.in.ibm.com>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="=-=-="
X-TM-AS-MML: disable
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 16031708-0013-0000-0000-00000320067D
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 202.81.31.146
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
X-List-Received-Date: Thu, 17 Mar 2016 08:46:58 -0000

--=-=-=
Content-Type: text/plain

Andrei Borzenkov <arvidjaar@gmail.com> writes:

> On Thu, Mar 17, 2016 at 11:04 AM, Nikunj A Dadhania
> <nikunj@linux.vnet.ibm.com> wrote:
>> net_default_interface=ofnet_net:dhcp
>> net_default_ip=(null)
>> net_default_mac=(null)
>> net_default_server=10.0.2.2
>> net_ofnet_net_dhcp_boot_file=ubuntu-installer/ppc64el/powerpc-ieee1275/core.elf
>> net_ofnet_net_dhcp_ip=10.0.2.15
>> net_ofnet_net_dhcp_mac=52:54:00:12:34:56
>
>
> OK, we probably need to export not only name, but also IP to match
> default case. Could you attach bootp reply packet?

Attached the pcap file, it has the request as well as the ack.

> I wonder if anyone ever seen or used net_if_dhcp_server_name variable;
> because net_boot sets interface name to card:dhcp, this actually
> becomes net_card_dhcp_dhcp_server_name. Someone would sure have
> noticed it.

Regards
Nikunj


--=-=-=
Content-Type: application/vnd.tcpdump.pcap
Content-Disposition: attachment; filename=qemu_guest.pcap
Content-Transfer-Encoding: base64

1MOyoQIABAAAAAAAAAAAAAAAAQABAAAA2QrmVinqBABWAQAAVgEAAP///////1JUABI0VggARQAB
SCQBAAD/EZakAAAAAP////8ARABDATRvQgEBBgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABSVAAS
NFYAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAANkK5lZ46gQATgIAAE4CAAD/
//////9SVQoAAgIIAEUQAkAAAAAAQBFsnAoAAgL/////AEMARAIs9tUCAQYAAAAAAAAAAAAAAAAA
CgACDwoAAgIAAAAAUlQAEjRWAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB1YnVudHUtaW5zdGFsbGVyL3BwYzY0
ZWwvcG93ZXJwYy1pZWVlMTI3NS9jb3JlLmVsZgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAGOCU2M1AQU2
BAoAAgIBBP///wADBAoAAgIGBAoAAgMzBAABUYD/AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAA==
--=-=-=--


