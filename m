Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1agT01-0005f3-8y
	for mharc-grub-devel@gnu.org; Thu, 17 Mar 2016 04:09:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60601)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nikunj@linux.vnet.ibm.com>) id 1agSzz-0005d7-Os
	for grub-devel@gnu.org; Thu, 17 Mar 2016 04:09:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nikunj@linux.vnet.ibm.com>) id 1agSzv-0001ZC-Mh
	for grub-devel@gnu.org; Thu, 17 Mar 2016 04:09:39 -0400
Received: from e28smtp03.in.ibm.com ([125.16.236.3]:34364)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nikunj@linux.vnet.ibm.com>) id 1agSzu-0001Ys-WA
	for grub-devel@gnu.org; Thu, 17 Mar 2016 04:09:35 -0400
Received: from localhost
	by e28smtp03.in.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use
	Only! Violators will be prosecuted
	for <grub-devel@gnu.org> from <nikunj@linux.vnet.ibm.com>;
	Thu, 17 Mar 2016 13:39:31 +0530
Received: from d28relay05.in.ibm.com (9.184.220.62)
	by e28smtp03.in.ibm.com (192.168.1.133) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Thu, 17 Mar 2016 13:39:23 +0530
X-IBM-Helo: d28relay05.in.ibm.com
X-IBM-MailFrom: nikunj@linux.vnet.ibm.com
X-IBM-RcptTo: grub-devel@gnu.org
Received: from d28av04.in.ibm.com (d28av04.in.ibm.com [9.184.220.66])
	by d28relay05.in.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
	u2H88vlP3604832
	for <grub-devel@gnu.org>; Thu, 17 Mar 2016 13:38:58 +0530
Received: from d28av04.in.ibm.com (localhost [127.0.0.1])
	by d28av04.in.ibm.com (8.14.4/8.14.4/NCO v10.0 AVout) with ESMTP id
	u2H89KAB014326
	for <grub-devel@gnu.org>; Thu, 17 Mar 2016 13:39:21 +0530
Received: from abhimanyu.in.ibm.com.vnet.linux.ibm.com (abhimanyu.in.ibm.com
	[9.124.35.92] (may be forged))
	by d28av04.in.ibm.com (8.14.4/8.14.4/NCO v10.0 AVin) with ESMTP id
	u2H89Kxa014317
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=NO); Thu, 17 Mar 2016 13:39:20 +0530
From: Nikunj A Dadhania <nikunj@linux.vnet.ibm.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: [PATCH] bootp: set is_def while processing dhcp ack
In-Reply-To: <877fh1wmwl.fsf@abhimanyu.in.ibm.com>
References: <1458117324-5685-1-git-send-email-nikunj@linux.vnet.ibm.com>
	<CAA91j0VZ6oc4xjZQ_aP7zF3==TqUsdZtTPC=tJUnidBjsN6u7g@mail.gmail.com>
	<87h9g63ey5.fsf@abhimanyu.in.ibm.com>
	<CAA91j0XWFNL-ZrLOS2PkR0Kmbn=8Nji_Ju-YtzNgkyJZS8eLRg@mail.gmail.com>
	<87a8lxwrw7.fsf@abhimanyu.in.ibm.com>
	<CAA91j0ULT3brzX6uW8pm94eSNru37rdn9nnDpRfEkEj0rSVa_Q@mail.gmail.com>
	<877fh1wmwl.fsf@abhimanyu.in.ibm.com>
User-Agent: Notmuch/0.21 (http://notmuchmail.org) Emacs/24.5.1
	(x86_64-redhat-linux-gnu)
Date: Thu, 17 Mar 2016 13:39:20 +0530
Message-ID: <874mc5wmof.fsf@abhimanyu.in.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain
X-TM-AS-MML: disable
x-cbid: 16031708-0009-0000-0000-00000B4F024A
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 125.16.236.3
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
X-List-Received-Date: Thu, 17 Mar 2016 08:09:40 -0000

Nikunj A Dadhania <nikunj@linux.vnet.ibm.com> writes:

> Andrei Borzenkov <arvidjaar@gmail.com> writes:
>
>> On Thu, Mar 17, 2016 at 9:16 AM, Nikunj A Dadhania
>> <nikunj@linux.vnet.ibm.com> wrote:
>>> Andrei Borzenkov <arvidjaar@gmail.com> writes:
>>>
>>>> You can already fetch this information from environment. Something like
>>>>
>>>> for i in 0 1 2 3 4 5; do
>>>>   eval "set ip=\$net_ofnet${i}_dhcp_server"
>>>
>>> I dont see net_ofnet0_dhcp_server or net_ofnet_dhcp_server set
>>>
>>
>> This should be net_ofnet0_dhcp_server_name, sorry. What variables are
>> set (could you show full list)?
>
> ?=0
> cmdpath=(ieee1275/disk)
> color_highlight=black/light-gray
> color_normal=light-gray/black
> default=
> feature_200_final=y
> feature_all_video_module=y
> feature_chainloader_bpb=y
> feature_default_font_path=y
> feature_menuentry_id=y
> feature_menuentry_options=y
> feature_nativedisk_cmd=y
> feature_ntldr=y
> feature_platform_search_hint=y
> feature_timeout_style=y
> grub_cpu=powerpc
> grub_platform=ieee1275
> lang=
> locale_dir=
> menuentry_id_option=--id
> net_default_interface=ofnet_net:dhcp
> net_default_ip=(null)
> net_default_mac=(null)
> net_default_server=10.0.2.2

This is with above patch, that is why net_default_server is set.

> net_ofnet_net_dhcp_boot_file=ubuntu-installer/ppc64el/powerpc-ieee1275/core.elf
> net_ofnet_net_dhcp_ip=10.0.2.15
> net_ofnet_net_dhcp_mac=52:54:00:12:34:56
> pager=1
> prefix=(ieee1275/disk,msdos2)/grub
> pxe_default_server=10.0.2.2
> root=ieee1275/disk,msdos2
> secondary_locale_dir=
> timeout_style=menu

Regards
Nikunj


