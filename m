Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ag9OR-0007k8-HJ
	for mharc-grub-devel@gnu.org; Wed, 16 Mar 2016 07:13:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44829)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ag9OL-0007aG-1A
	for grub-devel@gnu.org; Wed, 16 Mar 2016 07:13:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ag9OK-0001ql-3w
	for grub-devel@gnu.org; Wed, 16 Mar 2016 07:13:28 -0400
Received: from mail-ig0-x231.google.com ([2607:f8b0:4001:c05::231]:34318)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ag9OJ-0001qg-TC
	for grub-devel@gnu.org; Wed, 16 Mar 2016 07:13:28 -0400
Received: by mail-ig0-x231.google.com with SMTP id av4so113171238igc.1
	for <grub-devel@gnu.org>; Wed, 16 Mar 2016 04:13:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=NcSKtiMchHC9s6assnDGFA6IznTXSGQXoQpj1eN+mm4=;
	b=jpicGKExLwemA7/yALHSOO+vWozTdO9gxOK7aYkGS9WCT9XhMQbFsfpAJii744WsHH
	+oV4vpdrOn/lJ4urhYcN39n6FmmLHf2KDfl2/Vh+4Mgt/P6SK9wxiM8JED3J2H0oZIq8
	7EUmyy7wEhUqqFhxienNaBtsxhErsCcqkKeg808vNDz7nGmSyuW0GK3d+v7aGPIkBqro
	imBry+53dxKucu6SB7fYakK37N16epVnAhp7x/Jlec4tA0AV5cbdL8wtELXQ8kledC5D
	s/88L5d822+67vlqUgRFu8DJsTQ6UWeHkdiImcPOMQkf3fnJ+CWfsuqMjWy1bISDkyu3
	eq3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=NcSKtiMchHC9s6assnDGFA6IznTXSGQXoQpj1eN+mm4=;
	b=ZA7nvZMz5er4h8LwDiWddaRgFkIIhZJZxsecZhkUN74v6n4jtr/YzBb+LqAfhIivig
	sjvdVriCNtwzwBEuUw43FSW1kgACaVKAKP44QurcnlV1DMvfSw8GlqxJwqG5apJL4RyT
	V50NPRZ9OJU3fRs4e+Vt3cFk2WwkaKnv4rqf9jwEt+HsQaV6VLaCTAl1hRrKyUKuqcFQ
	HgEdA+caOEaCs4SIeC8f0zXHptroNZnuE5yklDGDeHiM4HrLriFlT3UHmWB7Ts2eVPbT
	u9nhbLCcDkqvBLZKiKSTNUNdXnDFYHstIOFlCsbJPkZUE+DOVg0W04n9nDjXypaIc/4K
	ymAw==
X-Gm-Message-State: AD7BkJJSJhKWYQoSdyDAzaXKTbew8VOBzMt3KeWu7POrQPdGeuZPsMvB3Un3Y1+/ATyJrUxPqw24h6DTHC9YRA==
MIME-Version: 1.0
X-Received: by 10.50.65.68 with SMTP id v4mr4543356igs.82.1458126807423; Wed,
	16 Mar 2016 04:13:27 -0700 (PDT)
Received: by 10.107.164.38 with HTTP; Wed, 16 Mar 2016 04:13:27 -0700 (PDT)
In-Reply-To: <87egba3cy7.fsf@abhimanyu.in.ibm.com>
References: <1458117324-5685-1-git-send-email-nikunj@linux.vnet.ibm.com>
	<CAA91j0VZ6oc4xjZQ_aP7zF3==TqUsdZtTPC=tJUnidBjsN6u7g@mail.gmail.com>
	<87h9g63ey5.fsf@abhimanyu.in.ibm.com>
	<CAA91j0XWFNL-ZrLOS2PkR0Kmbn=8Nji_Ju-YtzNgkyJZS8eLRg@mail.gmail.com>
	<87egba3cy7.fsf@abhimanyu.in.ibm.com>
Date: Wed, 16 Mar 2016 14:13:27 +0300
Message-ID: <CAA91j0UMow_TjgRJCBV3RffM89_LuRjibD0RVFOYiPSeRLijXg@mail.gmail.com>
Subject: Re: [PATCH] bootp: set is_def while processing dhcp ack
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Nikunj A Dadhania <nikunj@linux.vnet.ibm.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::231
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
X-List-Received-Date: Wed, 16 Mar 2016 11:13:33 -0000

On Wed, Mar 16, 2016 at 2:00 PM, Nikunj A Dadhania
<nikunj@linux.vnet.ibm.com> wrote:
>>>
>>> Thats what we are using in this current case, booting from the disk,
>>> and the grub.cfg has a netboot entry.
>>>
>>> menuentry 'Linux dev netboot' --class os {
>>>      insmod net
>>>      insmod ofnet
>>>      insmod tftp
>>>
>>>      net_bootp
>>>
>>>      echo 'Network status: '
>>>      net_ls_cards
>>>      net_ls_addr
>>>      net_ls_routes
>>>
>>>      echo 'Loading Linux ...'
>>>      linux  (tftp)/ubuntu-installer/ppc64el/vmlinux tasks=standard pkgsel/language-pack-patterns= pkgsel/install-language-support=false --- quiet
>>>      initrd     (tftp)/ubuntu-installer/ppc64el/initrd.gz
>>> }
>>>
>>
>> OK, so you attempt to configure everything. The first obvious question
>> is - *which* interface should now become default?
>
> In this case I only had one interface. So thats the default.
>
>> Your patch would make them compete, whoever is the last would win.
>
> Oh ok. Will "net_bootp" try all the interfaces ?
>

Yes. It is even documented :)

>> We would need to define some mechanism to designate interface as "default" here.
>>
>>>> server is stored in environment variable net_<if>_dhcp_server_name;
>>>> you are free to use it as needed, e.g. set $root and $prefix.
>>>>
>>
>> You can already fetch this information from environment. Something like
>>
>> for i in 0 1 2 3 4 5; do
>>   eval "set ip=\$net_ofnet${i}_dhcp_server"
>>   if [ -n "$ip" ]; then
>>     set boot_from=tftp,$ip
>>     break
>>   fi
>> done
>>
>
> Thanks, will try this out.
>
>> And later use ($boot_from) everywhere.
>
> Regards
> Nikunj
>

