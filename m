Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ag8m9-0005iv-D2
	for mharc-grub-devel@gnu.org; Wed, 16 Mar 2016 06:34:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55230)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ag8m3-0005eY-63
	for grub-devel@gnu.org; Wed, 16 Mar 2016 06:33:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ag8m2-0005RW-0I
	for grub-devel@gnu.org; Wed, 16 Mar 2016 06:33:55 -0400
Received: from mail-ig0-x231.google.com ([2607:f8b0:4001:c05::231]:37697)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ag8m1-0005RO-QK
	for grub-devel@gnu.org; Wed, 16 Mar 2016 06:33:53 -0400
Received: by mail-ig0-x231.google.com with SMTP id mh10so40210234igb.0
	for <grub-devel@gnu.org>; Wed, 16 Mar 2016 03:33:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=t6kWAo8AqeGF4/HCN/j1XDJICKY+9tmz9Wrd04xc04M=;
	b=wAQxq0cchDQWe/i3vc1sLHAXiV28TG5b96djM+wBaoN0ZK8iXGckHeWi43ecB4bHEs
	rny7q6GA2uHgF57/d2Ab1LP5ttTNPwa7CIL1mdnymPzobku41fQ+N5VFiOlXHbMJ6QEi
	DrG37yeP3qUQI5j0LVqodIUCv5tJZzNrgRD9qpvcXQtK1+iYPkX9Bczd2UferQJhetXQ
	6lmaiiHZ+a8Nth7yE0mcjSgENSBdfpAgXSGnKwsM2ciP/C3T004BesyeZ54EKGd8dhi1
	usK2sXd7JcAC+wacIvzRojhQtFp1kYZ6LPsj3RrSlnJbjnSwFHIh6horkr320IJcFa2d
	/lDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=t6kWAo8AqeGF4/HCN/j1XDJICKY+9tmz9Wrd04xc04M=;
	b=DjjWJuN/tz8CzzUCTFqZOEmw1o0JVsUW6VF8X8oZwbdKtgDAC9TCMmJZ8aP/zPt0dB
	4TkbtFPnSKXj5aQHxnJGPCvkGJhL3PdftKjfx0xSIGovdqeNL2tGJXKFVmv9NjTwXHRP
	WNV1PreFttpvTLSwNkB59itjFvjE6c5cd8rAJ0iEyzrkfOcSYWggWeSNw1UNPM8rMZpM
	lkDZkaPZofCSPdVZtR8M7Iastvkz7nzMOplmQbHpqRiZhLO4Yjxk5LE81H7++eDqVAR6
	joUobsNexR0PkFU/WzCnYn1AVIqj7MCKjASKu+pcXtm3RM0y6x5WtIgnKm+b+5SpYoyU
	qbIQ==
X-Gm-Message-State: AD7BkJL+lPxgxAKpbIt7tscSyq0Ence9kdSAyv7CkefN0Cqyda3XnDk8WXVD/e/2qOiuGqY2hDL9asH1JvewGw==
MIME-Version: 1.0
X-Received: by 10.50.79.168 with SMTP id k8mr4567279igx.55.1458124433119; Wed,
	16 Mar 2016 03:33:53 -0700 (PDT)
Received: by 10.107.164.38 with HTTP; Wed, 16 Mar 2016 03:33:53 -0700 (PDT)
In-Reply-To: <87h9g63ey5.fsf@abhimanyu.in.ibm.com>
References: <1458117324-5685-1-git-send-email-nikunj@linux.vnet.ibm.com>
	<CAA91j0VZ6oc4xjZQ_aP7zF3==TqUsdZtTPC=tJUnidBjsN6u7g@mail.gmail.com>
	<87h9g63ey5.fsf@abhimanyu.in.ibm.com>
Date: Wed, 16 Mar 2016 13:33:53 +0300
Message-ID: <CAA91j0XWFNL-ZrLOS2PkR0Kmbn=8Nji_Ju-YtzNgkyJZS8eLRg@mail.gmail.com>
Subject: Re: [PATCH] bootp: set is_def while processing dhcp ack
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::231
Cc: mpe@ellerman.id.au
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
X-List-Received-Date: Wed, 16 Mar 2016 10:33:59 -0000

On Wed, Mar 16, 2016 at 1:16 PM, Nikunj A Dadhania
<nikunj@linux.vnet.ibm.com> wrote:
> Hi Andrei,
>
> Thanks for a quick review.
>
> Andrei Borzenkov <arvidjaar@gmail.com> writes:
>> On Wed, Mar 16, 2016 at 11:35 AM, Nikunj A Dadhania
>> <nikunj@linux.vnet.ibm.com> wrote:
>>> While testing netboot on ppc64, found that the grub_net_default_server
>>> is not set even when the dhcp response has sent the server IP. This would
>>> result in a failure during netbooting with following error:
>>>
>>> error: no server is specified.
>>>
>>> This patch sets the is_def variable which would result in setting the
>>> grub_net_default_server and then netboot from the server.
>>>
>>> Signed-off-by: Nikunj A Dadhania <nikunj@linux.vnet.ibm.com>
>>> ---
>>>  grub-core/net/bootp.c | 2 +-
>>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>>
>>> diff --git a/grub-core/net/bootp.c b/grub-core/net/bootp.c
>>> index a088244..74b8b79 100644
>>> --- a/grub-core/net/bootp.c
>>> +++ b/grub-core/net/bootp.c
>>> @@ -278,7 +278,7 @@ grub_net_process_dhcp (struct grub_net_buff *nb,
>>>      }
>>>    grub_net_configure_by_dhcp_ack (name, card,
>>>                                   0, (const struct grub_net_bootp_packet *) nb->data,
>>> -                                 (nb->tail - nb->data), 0, 0, 0);
>>> +                                 (nb->tail - nb->data), 1, 0, 0);
>>
>> That's wrong, sorry. "is default" is intended to be used from initial
>> configuration based on information from firmware (i.e. - firmware does
>> PXE boot and we configure interface based on PXE packet firmware made
>> available for us).
>
>> If you call net_bootp manually,
>
> Thats what we are using in this current case, booting from the disk,
> and the grub.cfg has a netboot entry.
>
> menuentry 'Linux dev netboot' --class os {
>      insmod net
>      insmod ofnet
>      insmod tftp
>
>      net_bootp
>
>      echo 'Network status: '
>      net_ls_cards
>      net_ls_addr
>      net_ls_routes
>
>      echo 'Loading Linux ...'
>      linux  (tftp)/ubuntu-installer/ppc64el/vmlinux tasks=standard pkgsel/language-pack-patterns= pkgsel/install-language-support=false --- quiet
>      initrd     (tftp)/ubuntu-installer/ppc64el/initrd.gz
> }
>

OK, so you attempt to configure everything. The first obvious question
is - *which* interface should now become default? Your patch would
make them compete, whoever is the last would win.

We would need to define some mechanism to designate interface as "default" here.

>> server is stored in environment variable net_<if>_dhcp_server_name;
>> you are free to use it as needed, e.g. set $root and $prefix.
>>

You can already fetch this information from environment. Something like

for i in 0 1 2 3 4 5; do
  eval "set ip=\$net_ofnet${i}_dhcp_server"
  if [ -n "$ip" ]; then
    set boot_from=tftp,$ip
    break
  fi
done

And later use ($boot_from) everywhere.

>> Does your platform use PXE or some other protocol for netboot?
>
> Its not exactly same as PXE, below link explains that in detail:
>

Thank you for the link but it is irrelevant here.

> https://www.ibm.com/developerworks/community/wikis/home?lang=en#!/wiki/W51a7ffcf4dfd_4b40_9d82_446ebc23c550/page/Netbooting%20on%20POWER%20-%20An%20Introduction
>
> Basically, a DHCP request is sent and in the DHCP ACK, we get the
> details of client-ip, bootfile (core.elf of grub), server-ip, netmask,
> etc. Later tftp is used to get the kernel/initrd images.
>
> During this case everything else gets parsed properly except the
> server-ip. Which was under the is_def case.
>
>> We may need to provide platform-specific network configuration
>> function that understands how to fetch information from firmware.
>
> This information is not there in the firmware. Its there in the DHCP-ACK
> packet. When the firmware does the netboot, we have most of the
> information encoded in the device tree and is parsed fine in grub.
>
> In this case we have a disk and one of the entry is to netboot, thats
> when it fails.
>
> Regards,
> Nikunj
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

