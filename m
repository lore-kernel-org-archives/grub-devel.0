Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1agnn2-0002sH-27
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2016 02:21:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40629)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nikunj@linux.vnet.ibm.com>) id 1agnmz-0002rk-PM
	for grub-devel@gnu.org; Fri, 18 Mar 2016 02:21:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nikunj@linux.vnet.ibm.com>) id 1agnmu-0001U9-Mu
	for grub-devel@gnu.org; Fri, 18 Mar 2016 02:21:37 -0400
Received: from e23smtp04.au.ibm.com ([202.81.31.146]:50785)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nikunj@linux.vnet.ibm.com>) id 1agnmu-0001Tj-48
	for grub-devel@gnu.org; Fri, 18 Mar 2016 02:21:32 -0400
Received: from localhost
	by e23smtp04.au.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use
	Only! Violators will be prosecuted
	for <grub-devel@gnu.org> from <nikunj@linux.vnet.ibm.com>;
	Fri, 18 Mar 2016 16:11:19 +1000
Received: from d23dlp03.au.ibm.com (202.81.31.214)
	by e23smtp04.au.ibm.com (202.81.31.210) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Fri, 18 Mar 2016 16:11:18 +1000
X-IBM-Helo: d23dlp03.au.ibm.com
X-IBM-MailFrom: nikunj@linux.vnet.ibm.com
X-IBM-RcptTo: grub-devel@gnu.org
Received: from d23relay08.au.ibm.com (d23relay08.au.ibm.com [9.185.71.33])
	by d23dlp03.au.ibm.com (Postfix) with ESMTP id B194F357806B
	for <grub-devel@gnu.org>; Fri, 18 Mar 2016 17:10:53 +1100 (EST)
Received: from d23av02.au.ibm.com (d23av02.au.ibm.com [9.190.235.138])
	by d23relay08.au.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
	u2I6ADx542270856
	for <grub-devel@gnu.org>; Fri, 18 Mar 2016 17:10:38 +1100
Received: from d23av02.au.ibm.com (localhost [127.0.0.1])
	by d23av02.au.ibm.com (8.14.4/8.14.4/NCO v10.0 AVout) with ESMTP id
	u2I69FB2028528
	for <grub-devel@gnu.org>; Fri, 18 Mar 2016 17:09:15 +1100
Received: from abhimanyu.vnet.linux.ibm.com ([9.79.217.188])
	by d23av02.au.ibm.com (8.14.4/8.14.4/NCO v10.0 AVin) with ESMTP id
	u2I69CL2027778
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=NO); Fri, 18 Mar 2016 17:09:14 +1100
From: Nikunj A Dadhania <nikunj@linux.vnet.ibm.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: [PATCH] bootp: set is_def while processing dhcp ack
In-Reply-To: <CAA91j0XSypwjchNxjBjrm9yK0VmjauPLCPxFfVQyVn5SMfGfoQ@mail.gmail.com>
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
	<CAA91j0XSypwjchNxjBjrm9yK0VmjauPLCPxFfVQyVn5SMfGfoQ@mail.gmail.com>
User-Agent: Notmuch/0.21 (http://notmuchmail.org) Emacs/24.5.1
	(x86_64-redhat-linux-gnu)
Date: Fri, 18 Mar 2016 11:38:42 +0530
Message-ID: <87bn6c5ndh.fsf@abhimanyu.i-did-not-set--mail-host-address--so-tickle-me>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-TM-AS-MML: disable
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 16031806-0013-0000-0000-0000034B043A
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
X-List-Received-Date: Fri, 18 Mar 2016 06:21:38 -0000

Andrei Borzenkov <arvidjaar@gmail.com> writes:

> On Fri, Mar 18, 2016 at 8:06 AM, Nikunj A Dadhania
> <nikunj@linux.vnet.ibm.com> wrote:
>> Andrei Borzenkov <arvidjaar@gmail.com> writes:
>>
>>> 17.03.2016 11:45, Nikunj A Dadhania =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>> Andrei Borzenkov <arvidjaar@gmail.com> writes:
>>>>
>>>>> On Thu, Mar 17, 2016 at 11:04 AM, Nikunj A Dadhania
>>>>> <nikunj@linux.vnet.ibm.com> wrote:
>>>>>> net_default_interface=3Dofnet_net:dhcp
>>>>>> net_default_ip=3D(null)
>>>>>> net_default_mac=3D(null)
>>>>>> net_default_server=3D10.0.2.2
>>>>>> net_ofnet_net_dhcp_boot_file=3Dubuntu-installer/ppc64el/powerpc-ieee=
1275/core.elf
>>>>>> net_ofnet_net_dhcp_ip=3D10.0.2.15
>>>>>> net_ofnet_net_dhcp_mac=3D52:54:00:12:34:56
>>>>>
>>>>>
>>>>> OK, we probably need to export not only name, but also IP to match
>>>>> default case. Could you attach bootp reply packet?
>>>>
>>>> Attached the pcap file, it has the request as well as the ack.
>>>>
>>>>> I wonder if anyone ever seen or used net_if_dhcp_server_name variable;
>>>>> because net_boot sets interface name to card:dhcp, this actually
>>>>> becomes net_card_dhcp_dhcp_server_name. Someone would sure have
>>>>> noticed it.
>>>>
>>>
>>> Please test attached patch. It sets net_<card>_dhcp_server_ip variable.
>>>
>>> We probably need to offer programmatic way to iterate through all cards
>>> in CLI. But as long as you have single card with known name it should be
>>> OK.
>>
>> So the variable net_ofnet_net_dhcp_server_ip is set now, although the
>> boot does not proceed and bails out.
>>
>
> There is misunderstanding. Of course you need to change your script to
> actually use this variable. It does not magically set default server.

Yes, i was expecting that setting *device=3Dtftp,server-ip might do the
trick.

So I did following for picking up the server IP, and this works:

    set net_default_server=3D$net_ofnet_net_dhcp_server_ip

As you had mentioned, can we have a programmatic way ?

Regards
Nikunj



