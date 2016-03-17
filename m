Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1agSLL-0008Bu-Vj
	for mharc-grub-devel@gnu.org; Thu, 17 Mar 2016 03:27:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51131)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agSLJ-0008BB-Ko
	for grub-devel@gnu.org; Thu, 17 Mar 2016 03:27:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agSLI-0006oL-RU
	for grub-devel@gnu.org; Thu, 17 Mar 2016 03:27:37 -0400
Received: from mail-io0-x22d.google.com ([2607:f8b0:4001:c06::22d]:34945)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agSLI-0006oH-Lx
	for grub-devel@gnu.org; Thu, 17 Mar 2016 03:27:36 -0400
Received: by mail-io0-x22d.google.com with SMTP id o5so4727008iod.2
	for <grub-devel@gnu.org>; Thu, 17 Mar 2016 00:27:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=QWYLR4YKooV6jeD3Rlxu8MiY6y16Xybc7nQQu0RWpas=;
	b=iTB+4HSi97LgT4jg3awSQDD2HcnzaiXxfsIJW9b2QMANHUbSHnlrWEBcwM852NQxw5
	HegZhOuU6jzMNXBzeJCli9R4ZtcxSvUjbV88YalKbodRDd8hcVYbjZKyBxIiqFACKn6o
	mqAfjpFiGv2jq9GR5SI+W6ZdW3B4jNLQQmqbtw6oKfL7dxz/+4uIlWGcQ0z0Hq4xpqIz
	80WpXOaL6yveYb//crz4KREgYJoz0zDEtuEkPsQqVffUjk6VZccHsVvR7Rr4t68Yd6qb
	7Jh55nJo2RckwGjfGgJtSQZ81aHxauPdS99cbSMhx8zVpUWnmvArjrKvQFCUiSX+phj2
	2l/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=QWYLR4YKooV6jeD3Rlxu8MiY6y16Xybc7nQQu0RWpas=;
	b=dd0TcJCQsLY6p48RRa/4ZJdtSWZTKnTVceVyEKb47H588fdMCgOBiG9ah6LZdffUrP
	pyvsjjg+rycsX9PkOdbuBRqQ9YghU8WikNGz7DilcwYjgR9jGbLT4qiQisn4fh+MbiHL
	yEBA8cKPG7VhH6KTg7cd0FJO4x7VhaGr27MPeGbTJqgJgZnetpx/SKMowI1tDz+tP5Og
	QRlYpMLwlH+iyyIa1M1sg82zdVSSMLFK+M/VLjxUR1DJS1rPE+LTnvPQcOlvr3YZS836
	u95tPCT5F0k1RiAG3JZm6YlYIa9CehAsg5MgzhpyF7zmTH1laepALb0HyGTVKwq7aVsk
	QLxQ==
X-Gm-Message-State: AD7BkJJE0sUazK3Q2iyohMBnAfhhFzfJBlHukmFCp5aHrpl60iX8OVQhH/V4W7QLQ8bcujUx87zgNko1FFOS8w==
MIME-Version: 1.0
X-Received: by 10.107.148.202 with SMTP id w193mr9059180iod.82.1458199656031; 
	Thu, 17 Mar 2016 00:27:36 -0700 (PDT)
Received: by 10.107.164.38 with HTTP; Thu, 17 Mar 2016 00:27:35 -0700 (PDT)
In-Reply-To: <87a8lxwrw7.fsf@abhimanyu.in.ibm.com>
References: <1458117324-5685-1-git-send-email-nikunj@linux.vnet.ibm.com>
	<CAA91j0VZ6oc4xjZQ_aP7zF3==TqUsdZtTPC=tJUnidBjsN6u7g@mail.gmail.com>
	<87h9g63ey5.fsf@abhimanyu.in.ibm.com>
	<CAA91j0XWFNL-ZrLOS2PkR0Kmbn=8Nji_Ju-YtzNgkyJZS8eLRg@mail.gmail.com>
	<87a8lxwrw7.fsf@abhimanyu.in.ibm.com>
Date: Thu, 17 Mar 2016 10:27:35 +0300
Message-ID: <CAA91j0ULT3brzX6uW8pm94eSNru37rdn9nnDpRfEkEj0rSVa_Q@mail.gmail.com>
Subject: Re: [PATCH] bootp: set is_def while processing dhcp ack
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Nikunj A Dadhania <nikunj@linux.vnet.ibm.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::22d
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
X-List-Received-Date: Thu, 17 Mar 2016 07:27:38 -0000

On Thu, Mar 17, 2016 at 9:16 AM, Nikunj A Dadhania
<nikunj@linux.vnet.ibm.com> wrote:
> Andrei Borzenkov <arvidjaar@gmail.com> writes:
>
>> On Wed, Mar 16, 2016 at 1:16 PM, Nikunj A Dadhania
>> <nikunj@linux.vnet.ibm.com> wrote:
>>> Hi Andrei,
>>>
>>>> If you call net_bootp manually,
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
>> is - *which* interface should now become default? Your patch would
>> make them compete, whoever is the last would win.
>>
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
>
> I dont see net_ofnet0_dhcp_server or net_ofnet_dhcp_server set
>

This should be net_ofnet0_dhcp_server_name, sorry. What variables are
set (could you show full list)?

>>   if [ -n "$ip" ]; then
>>     set boot_from=tftp,$ip
>>     break
>>   fi
>> done
>>
>> And later use ($boot_from) everywhere.
>
> Regards
> Nikunj
>

