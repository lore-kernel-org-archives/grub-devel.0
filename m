Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fIKSF-0004Xx-Ro
	for mharc-grub-devel@gnu.org; Mon, 14 May 2018 16:52:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38230)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fIKSD-0004Xn-87
	for grub-devel@gnu.org; Mon, 14 May 2018 16:52:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fIKS8-0007Gm-AQ
	for grub-devel@gnu.org; Mon, 14 May 2018 16:52:21 -0400
Received: from mail-wr0-x243.google.com ([2a00:1450:400c:c0c::243]:37951)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fIKS8-0007Eq-2n
	for grub-devel@gnu.org; Mon, 14 May 2018 16:52:16 -0400
Received: by mail-wr0-x243.google.com with SMTP id 94-v6so13734406wrf.5
	for <grub-devel@gnu.org>; Mon, 14 May 2018 13:52:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=reply-to:subject:to:references:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-language:content-transfer-encoding;
	bh=BdY0YR6wjEACRB+lsDumGKF3p6jTCQScpZ0DMzvl1h8=;
	b=JXqVjBHdILiQGxpmzrHvF8V/64aB6RM4OK6Nbu1yQTLaNOHlsn02aIyYzmATEQyvnv
	0+T29RYbLoVBjcjJRzSlF005V99ep5Ovf5gW4JRjzDiigoLpdatI6NlDiqjJ3LTrcW7i
	hKqvT/8DL7PRVygfdr0cbEvOUCNwBPeNXQahPiXrRXWy7Oziw5pa2uj2f1UQQFIaL4DZ
	CgRjFWITpdM63QSe7sFVevt9FzKad73hIl2B2fQqA/pJfBt7CHLnfg6DZzXjS9QA0Vuf
	/veqYoI8CaaSg0m1eS9+j14EseSZvFtdvNiY9h0hXSm/+Co3PCeAWXmyWGImUMsw8x7z
	eNOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:reply-to:subject:to:references:from:message-id
	:date:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=BdY0YR6wjEACRB+lsDumGKF3p6jTCQScpZ0DMzvl1h8=;
	b=ibeCB5ScJZONjKcmNnPSIqnn7Ijw/gRUaii9K/FwZ7HoKR12ntjDWqhRMQZczbJhFu
	5tQE6ITAab6kAkPESkVbj17eZUaRUO68aMjyWvwc8wCOOLknP5oButEkWHcAV2n81Afa
	DfAn7aAzUK5xqbO5/TBmHq8ujSdBCGrQJ84vlgL7KTO8GJBb1MiDLfTl3TwOU7DGHeBQ
	1Up4mYgiweL1e9Dq/6vFT3bzRPIwNbhcvHwlM+p7z+1dWSLB80tS4pRYVcEvN+DlHa95
	xPlYkr7AmXrh896DbFeTFgWlNvf5f+rCIpxj36R6SWhls7+bg947Ra0GJKbg0ydj8fnv
	8LTw==
X-Gm-Message-State: ALKqPwdPVVShMmuJbDdNBWq/dwonKNY/kTXmwlnkWqlS0r+UvB38fD0U
	4hi/lkI+DFNdzuC4wKOelP4+aw==
X-Google-Smtp-Source: AB8JxZpP0bKob0ETGq39wRev+X/H+hv5/UL6nxebQrupu02pO50ulPJoUknUydpdg8LNBBN8VwkKHg==
X-Received: by 2002:adf:9978:: with SMTP id
	x111-v6mr7802270wrb.135.1526331134346; 
	Mon, 14 May 2018 13:52:14 -0700 (PDT)
Received: from venice.bhome (94-38-2-55.adsl-ull.clienti.tiscali.it.
	[94.38.2.55]) by smtp.googlemail.com with ESMTPSA id
	n71-v6sm14902177wmi.14.2018.05.14.13.52.13 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 14 May 2018 13:52:13 -0700 (PDT)
Reply-To: kreijack@inwind.it
Subject: Re: [PATCH 7/8] Make more generic the code for raid6 rebuilding
To: grub-devel@gnu.org
References: <20180511192446.15942-1-kreijack@inwind.it>
	<20180511192446.15942-8-kreijack@inwind.it>
	<20180514185710.GH8760@router-fw-old.local.net-space.pl>
From: Goffredo Baroncelli <kreijack@gmail.com>
Message-ID: <0284ab40-a7d0-5f49-190c-79d99feb7eb4@gmail.com>
Date: Mon, 14 May 2018 22:52:11 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.7.0
MIME-Version: 1.0
In-Reply-To: <20180514185710.GH8760@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::243
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 14 May 2018 20:52:22 -0000

On 05/14/2018 08:57 PM, Daniel Kiper wrote:
> On Fri, May 11, 2018 at 09:24:45PM +0200, Goffredo Baroncelli wrote:
[...]
> 
>> +			    char *buf, grub_uint64_t sector, grub_size_t size,
>> +			    raid_recover_read_t read_func, int layout)
> 
> s/read_func/read_node/
> 
> Hmmm... Could not you create a struct for this call?

What do you mean ? Do you mean passing a (pointer of a) struct instead of passing all these arguments ?

> 
> Daniel
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 


-- 
gpg @keyserver.linux.it: Goffredo Baroncelli <kreijackATinwind.it>
Key fingerprint BBF5 1610 0B64 DAC6 5F7D  17B2 0EDA 9B37 8B82 E0B5

