Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1agnzv-0001LR-OO
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2016 02:34:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42270)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nikunj@linux.vnet.ibm.com>) id 1agnzt-0001IQ-5V
	for grub-devel@gnu.org; Fri, 18 Mar 2016 02:34:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nikunj@linux.vnet.ibm.com>) id 1agnzp-0004st-RQ
	for grub-devel@gnu.org; Fri, 18 Mar 2016 02:34:57 -0400
Received: from e28smtp06.in.ibm.com ([125.16.236.6]:37934)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nikunj@linux.vnet.ibm.com>) id 1agnzp-0004sm-4z
	for grub-devel@gnu.org; Fri, 18 Mar 2016 02:34:53 -0400
Received: from localhost
	by e28smtp06.in.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use
	Only! Violators will be prosecuted
	for <grub-devel@gnu.org> from <nikunj@linux.vnet.ibm.com>;
	Fri, 18 Mar 2016 12:04:49 +0530
Received: from d28relay01.in.ibm.com (9.184.220.58)
	by e28smtp06.in.ibm.com (192.168.1.136) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Fri, 18 Mar 2016 12:04:47 +0530
X-IBM-Helo: d28relay01.in.ibm.com
X-IBM-MailFrom: nikunj@linux.vnet.ibm.com
X-IBM-RcptTo: grub-devel@gnu.org
Received: from d28av01.in.ibm.com (d28av01.in.ibm.com [9.184.220.63])
	by d28relay01.in.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
	u2I6YkdO44105798
	for <grub-devel@gnu.org>; Fri, 18 Mar 2016 12:04:47 +0530
Received: from d28av01.in.ibm.com (localhost [127.0.0.1])
	by d28av01.in.ibm.com (8.14.4/8.14.4/NCO v10.0 AVout) with ESMTP id
	u2IC3XxT015805
	for <grub-devel@gnu.org>; Fri, 18 Mar 2016 17:33:34 +0530
Received: from abhimanyu.vnet.linux.ibm.com ([9.79.217.188])
	by d28av01.in.ibm.com (8.14.4/8.14.4/NCO v10.0 AVin) with ESMTP id
	u2IC3VTH015762
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Fri, 18 Mar 2016 17:33:32 +0530
From: Nikunj A Dadhania <nikunj@linux.vnet.ibm.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: [PATCH] bootp: set is_def while processing dhcp ack
In-Reply-To: <CAA91j0WqMERXqjJX7=FbmJP8M9gnGfbBPoO9MiE6wDbR6rrSSQ@mail.gmail.com>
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
	<87bn6c5ndh.fsf@abhimanyu.i-did-not-set--mail-host-address--so-tickle-me>
	<CAA91j0WqMERXqjJX7=FbmJP8M9gnGfbBPoO9MiE6wDbR6rrSSQ@mail.gmail.com>
User-Agent: Notmuch/0.21 (http://notmuchmail.org) Emacs/24.5.1
	(x86_64-redhat-linux-gnu)
Date: Fri, 18 Mar 2016 12:04:43 +0530
Message-ID: <878u1g5m64.fsf@abhimanyu.i-did-not-set--mail-host-address--so-tickle-me>
MIME-Version: 1.0
Content-Type: text/plain
X-TM-AS-MML: disable
x-cbid: 16031806-0021-0000-0000-00000AE60A06
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 125.16.236.6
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
X-List-Received-Date: Fri, 18 Mar 2016 06:34:58 -0000

Andrei Borzenkov <arvidjaar@gmail.com> writes:

> On Fri, Mar 18, 2016 at 9:08 AM, Nikunj A Dadhania
> <nikunj@linux.vnet.ibm.com> wrote:
>>>>>>
>>>>>>> I wonder if anyone ever seen or used net_if_dhcp_server_name variable;
>>>>>>> because net_boot sets interface name to card:dhcp, this actually
>>>>>>> becomes net_card_dhcp_dhcp_server_name. Someone would sure have
>>>>>>> noticed it.
>>>>>>
>>>>>
>>>>> Please test attached patch. It sets net_<card>_dhcp_server_ip variable.
>>>>>
>>>>> We probably need to offer programmatic way to iterate through all cards
>>>>> in CLI. But as long as you have single card with known name it should be
>>>>> OK.
>>>>
>>>> So the variable net_ofnet_net_dhcp_server_ip is set now, although the
>>>> boot does not proceed and bails out.
>>>>
>>>
>>> There is misunderstanding. Of course you need to change your script to
>>> actually use this variable. It does not magically set default server.
>>
>> Yes, i was expecting that setting *device=tftp,server-ip might do the
>> trick.
>>
>> So I did following for picking up the server IP, and this works:
>>
>>     set net_default_server=$net_ofnet_net_dhcp_server_ip
>>
>> As you had mentioned, can we have a programmatic way ?
>>
>
> The above looks pretty much programmatic to me :)

Sure, this will do :)

> That's more a policy question - how do you determine which
> card/interface to use (remember, there could be any number of them).
> As you come here from disk boot, you could define card name in
> environment block as example.

Thanks for the support, you are free to add my

Tested-by:  Nikunj A Dadhania <nikunj@linux.vnet.ibm.com>



