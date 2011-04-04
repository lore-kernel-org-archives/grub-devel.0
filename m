Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q6iAz-0000bT-Py
	for mharc-grub-devel@gnu.org; Mon, 04 Apr 2011 07:42:33 -0400
Received: from [140.186.70.92] (port=43948 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q6iAw-0000bI-Vy
	for grub-devel@gnu.org; Mon, 04 Apr 2011 07:42:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q6iAu-00068G-Un
	for grub-devel@gnu.org; Mon, 04 Apr 2011 07:42:30 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:36435)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q6iAu-000689-Nz
	for grub-devel@gnu.org; Mon, 04 Apr 2011 07:42:28 -0400
Received: by bwz17 with SMTP id 17so4503326bwz.0
	for <grub-devel@gnu.org>; Mon, 04 Apr 2011 04:42:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:content-type
	:content-transfer-encoding;
	bh=1sJfl2IFE6wkLN3fJaDQN89Nqv+6OiOR0bb+6u2i5AM=;
	b=P/qnGMEZzaPXK76PFD1ZZBC2kPe2jW92J6QlGKQ4TNB1hBW68LOp9FhfhmW2ryiXXi
	TmQqpQmi9uKS63u5Iay86IyzeIvkK84X8I5ohR+HhfOxfSiGKEl9BaVxt+Si+yMcUQk+
	VwBK+P8jULNpnHPkYHE+WW+4i/F02rgnhOoXQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type:content-transfer-encoding;
	b=HYk3K0oljS7/eIZqkUYUNu51zG1JVnHxC3HJ8dKwI57y3lf0TfEkLrlv0rtpmz2rlH
	TmAAYpXADxzIL3RQG5elwFwrOne4R5hlCaQeU2qIfOdlweyh6CTVytFJGgtYl1m1wM+I
	FKsWa1qrot0DWFsTjJSJWOwOee1wFoQo4xusw=
Received: by 10.204.7.3 with SMTP id b3mr2617336bkb.160.1301917347804;
	Mon, 04 Apr 2011 04:42:27 -0700 (PDT)
Received: from debian.x201.phnet (gprs31.swisscom-mobile.ch [193.247.250.31])
	by mx.google.com with ESMTPS id 16sm3022996bkm.18.2011.04.04.04.42.24
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 04 Apr 2011 04:42:25 -0700 (PDT)
Message-ID: <4D99AE9F.60908@gmail.com>
Date: Mon, 04 Apr 2011 13:42:23 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <AANLkTimVNo5GNY8m6b6cAFtSAt0HVithfy2tPOWQB+2P@mail.gmail.com>	<4D3DB112.2000008@gmail.com>	<AANLkTim=PT0CxvxjLXqa6BJa+SQcUp3_kFGnweBvrtiW@mail.gmail.com>	<4D3DC48F.20906@gmail.com>	<AANLkTim9Gv9pE27oqp0XExU9wG09Z=waJ3UqvEmLrwE+@mail.gmail.com>	<AANLkTinbYuH4UapeAH0LsoxS12oaEL125DGb+zB4E1Fr@mail.gmail.com>	<AANLkTi=Zpiqom5sB+1ZeoKT5Vt3xpAPdbtBv9aCCE0Ca@mail.gmail.com>	<4D3EC007.3060500@gmail.com>	<AANLkTi=SSPFtk+GuOkhzfRvbiNA0LpxFwFwqEBrH8NJe@mail.gmail.com>
	<AANLkTinftCvdmueJeWauBt6NQwdMjpPRcR8rygrfRSa8@mail.gmail.com>
In-Reply-To: <AANLkTinftCvdmueJeWauBt6NQwdMjpPRcR8rygrfRSa8@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
Cc: Alberich de megres <alberich2k5@gmail.com>
Subject: Re: GRUB_THEME
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 04 Apr 2011 11:42:32 -0000

On 26.01.2011 13:34, Alberich de megres wrote:
> Anyone can help me?
>
> I still couldn't get nothing more than a black screen usin the full proto theme.
> Also i tried i file with only 3 lines (those for the title and ots
> color) but nothing.
>
> What am i doing wrong?
>
Perhaps you use old version. I've just retested with 
http://www2.apebox.org/wordpress/linux/228/ and it works.
>
>> title-text: "Boot Menu"
>> title-font: "Helvetica Regular 18"
>> title-color: "40, 40, 40"
>>
It doesn't contain sizes

-- 
Regards
Vladimir 'φ-coder/phcoder' Serbinenko


