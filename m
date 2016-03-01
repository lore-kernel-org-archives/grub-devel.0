Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aaq58-0002jn-JO
	for mharc-grub-devel@gnu.org; Tue, 01 Mar 2016 14:35:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36048)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aaq56-0002jR-0R
	for grub-devel@gnu.org; Tue, 01 Mar 2016 14:35:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aaq53-0001Er-6X
	for grub-devel@gnu.org; Tue, 01 Mar 2016 14:35:39 -0500
Received: from mail-lf0-x22c.google.com ([2a00:1450:4010:c07::22c]:32870)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aaq52-0001Eb-Ja
	for grub-devel@gnu.org; Tue, 01 Mar 2016 14:35:36 -0500
Received: by mail-lf0-x22c.google.com with SMTP id v124so27441815lff.0
	for <grub-devel@gnu.org>; Tue, 01 Mar 2016 11:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=PQVBQLNOhTJGEAmJZuWQNTJ5CqfU4IQJZuR/nJOBu+Q=;
	b=Vhz4u6/L1MZDX7/ydod6fh70VjGxiEqSIAWri3jUXJ4UALNo/1EIjVsLh6L9LJU0c+
	ZCxcyAfpRA58Th1FfxiNMLmG67Qwp71ArP0jxx4jYq1NppWRrPgRFI5nAXMV/KNu39Is
	xdxscmOpDyKcD5/7+NfkflxyPe/dOwutEZsNp7hm+hfkRV4Vf15Oe6sQcdi8CzMPAzOI
	x2OOcuIHLfv8gopm96kooBapl4D29ypAOfFJrGJ765PsoCxmQeb8ya48aYtghphFxH1d
	fagS2LQkor8TeX7eOGgdOa+JcJghGkCRKzduQD1Jz7H/u/ZAhhj/vDoHxAFwS1CUhpUP
	ZgKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=PQVBQLNOhTJGEAmJZuWQNTJ5CqfU4IQJZuR/nJOBu+Q=;
	b=iFcJzrulqPeaV26yCm8U5oi/BiL+sxgMfgbOXOcWu/2pSIF5K7wTurBd1DaLBropGB
	uF3zFN+t0KwjncJPxj9NlO+FvwYqimtfXn8l6qBEi9RLfzMqengYvg2lC3vYt9dSDu/M
	796WROsQhFEyE/6uKJ6IrDVYXFqKg/3huLXMk2bfCYs74M3Z7V+YFM2okDWFhhEg+K2w
	mrQLRF+sEAnupfnvBXSqGw8mSd4xErunWGhha7IOHXtFEP17d1gheIGQ349qSVn+hdJZ
	PVliFa1+YIrfkVYsfo2/tduMLizti7qLDUuLcY1rRm1IXsm2Ky2Lp6mZLMvO3747Qwlw
	NDTA==
X-Gm-Message-State: AD7BkJJpfM9AMjbZq1uCd+G5a2rBCEPfKtnnwTY9My1reJStapDMnqkJQXLxdSHXDyLmQw==
X-Received: by 10.25.213.196 with SMTP id m187mr8752502lfg.67.1456860935401;
	Tue, 01 Mar 2016 11:35:35 -0800 (PST)
Received: from [192.168.1.41] (ppp109-252-76-159.pppoe.spdop.ru.
	[109.252.76.159])
	by smtp.gmail.com with ESMTPSA id y3sm5010682lbk.40.2016.03.01.11.35.34
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 01 Mar 2016 11:35:34 -0800 (PST)
Subject: Re: [PATCH] bootp: use the ipv* version given by the dhcp server
To: Josef Bacik <jbacik@fb.com>,
	The development of GNU GRUB <grub-devel@gnu.org>, kernel-team@fb.com
References: <1456341036-13185-1-git-send-email-jbacik@fb.com>
	<56D1E583.3090705@gmail.com> <56D5C49B.6060708@fb.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
X-Enigmail-Draft-Status: N1110
Message-ID: <56D5EF05.90705@gmail.com>
Date: Tue, 1 Mar 2016 22:35:33 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.5.1
MIME-Version: 1.0
In-Reply-To: <56D5C49B.6060708@fb.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22c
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
X-List-Received-Date: Tue, 01 Mar 2016 19:35:41 -0000

01.03.2016 19:34, Josef Bacik пишет:
> On 02/27/2016 01:05 PM, Andrei Borzenkov wrote:
>> 24.02.2016 22:10, Josef Bacik пишет:
>>> We were setting DNS_OPTION_PREVER_IPV* based on which version of the
>>> dhcp
>>> request we go back.  However this would mean that we would mistakenly
>>> fall back
>>> on ipv4 in an ipv6 only system, or vice versa.  For the sake of
>>> simplicity lets
>>> only use the ip version for the dns server we got in our dhcp
>>> response.  Thanks,
>>>
>>> Signed-off-by: Josef Bacik <jbacik@fb.com>
>>> ---
>>>   grub-core/net/bootp.c | 4 ++--
>>>   1 file changed, 2 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/grub-core/net/bootp.c b/grub-core/net/bootp.c
>>> index 345ad7a..cde818c 100644
>>> --- a/grub-core/net/bootp.c
>>> +++ b/grub-core/net/bootp.c
>>> @@ -95,7 +95,7 @@ parse_dhcp_vendor (const char *name, const void
>>> *vend, int limit, int *mask)
>>>           struct grub_net_network_level_address s;
>>>           s.type = GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV4;
>>>           s.ipv4 = grub_get_unaligned32 (ptr);
>>> -        s.option = DNS_OPTION_PREFER_IPV4;
>>> +        s.option = DNS_OPTION_IPV4;
>>>           grub_net_add_dns_server (&s);
>>>           ptr += 4;
>>>             }
>>> @@ -492,7 +492,7 @@ get_dhcpv6_dns_address (const struct
>>> grub_net_dhcpv6_packet *packet,
>>>         (la + i)->type = GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;
>>>         (la + i)->ipv6[0] = grub_get_unaligned64 (pa);
>>>         (la + i)->ipv6[1] = grub_get_unaligned64 (pa + 8);
>>> -      (la + i)->option = DNS_OPTION_PREFER_IPV6;
>>> +      (la + i)->option = DNS_OPTION_IPV6;
>>>       }
>>>
>>>     *addr = la;
>>>
>>
>> that's pretty radical behavior change. It may break existing
>> configuration. As the only justification is side stepping issues in
>> current DNS implementation I think we should rather fix implementation.
>>
> 
> No, the justification is that if you have ipv6 only systems
> "PREFER_IPV6" isn't the appropriate behavior.  The fact is you are only
> going to get ipv6 dns servers from dhcpv6 responses and same for ipv4,
> you don't want to "prefer", you want to bind it to the response you get
> to avoid trying an incompatible ip version that you can't talk to.
> 

How do you know it is ipv6 only system? People are quite creative in
grub.cfg and the fact that firmware boots over IPv6 does not mean
grub.cfg cannot call net_bootp.

>> And even if it does not break things knowing that host has "other" IP
>> and additional interface may be needed is IMHO more useful than getting
>> confusing "host does not exist".
>>
> 
> The end result is the same, you can't talk to it.  This is the same
> behavior you get when you try to ping ipv6.google.com from a non-ipv6
> system, it'll say it can't find the host, which is true,

bor@bor-Latitude-E5450:~/obs/home:arvidjaar:grub2-next/grub2$ ping6
ipv6.google.com
connect: Network is unreachable

ping is IPv4 only program so it asks for A only.

> there is no way
> we can talk to it so it can't see it.  This isn't going to break
> existing setups at all,

The question is not, whether it does not break something, but what does
it fix? The bug is that we get IPv4 address when we asked for IPv6 if
available. *That* is real bug and *that* should be fixed. This patch
just hides it, sorry.

> it just removes unexpected behavior in mixed and
> ipv6 only environments.

Well ... filtering DNS replies based on which interfaces are configured
looks sensible; but that is topic for post-2.02.

