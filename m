Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LUgQK-0008Ls-Cy
	for mharc-grub-devel@gnu.org; Wed, 04 Feb 2009 07:00:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LUgQI-0008LM-6B
	for grub-devel@gnu.org; Wed, 04 Feb 2009 07:00:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LUgQG-0008KZ-E1
	for grub-devel@gnu.org; Wed, 04 Feb 2009 07:00:05 -0500
Received: from [199.232.76.173] (port=33630 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LUgQG-0008KU-8a
	for grub-devel@gnu.org; Wed, 04 Feb 2009 07:00:04 -0500
Received: from fg-out-1718.google.com ([72.14.220.153]:11618)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LUgQF-0005W8-HY
	for grub-devel@gnu.org; Wed, 04 Feb 2009 07:00:03 -0500
Received: by fg-out-1718.google.com with SMTP id l27so1343831fgb.30
	for <grub-devel@gnu.org>; Wed, 04 Feb 2009 04:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=xKfCukPCfWiMmiwLPH6Mek0pmTikHHIczNrNXGodM8A=;
	b=lwYRZ5SW7WneI6AnpLMbnqu2d5T72CzlBQ9AK2sVF9yIoAuzXDomM5SpT/cjXGsM8I
	VL9G+hci0znEC+xzyB0VWwb15rhL6gHVUPHz5Ub7FlfAz9oqVfofO/tpIGeVGtK7x5j/
	MnlJpzPY9FhpWofJyl/OS2hmmMk1XWlCq+sCs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=E8Q7rxYxgzReA3KZUDPJezlSGLPFnX6d2c1USgtNdpbPYBy9adZ4F/CNNp0mUxHucN
	yZxebzJSLwfqlAXpdlSVI6u9+iF2LbRWK+mC7mFzWFedI5E9SK1h6MDF7xsffQWwyyix
	AKjsJrmDjrHhVmHHZZ0o3fdzhBY6RWZEMuyPU=
Received: by 10.86.91.3 with SMTP id o3mr2406614fgb.60.1233748801345;
	Wed, 04 Feb 2009 04:00:01 -0800 (PST)
Received: from ?192.168.1.25? (119-114.62-81.cust.bluewin.ch [81.62.114.119])
	by mx.google.com with ESMTPS id e11sm208180fga.30.2009.02.04.03.59.59
	(version=SSLv3 cipher=RC4-MD5); Wed, 04 Feb 2009 04:00:00 -0800 (PST)
Message-ID: <4989833E.30803@gmail.com>
Date: Wed, 04 Feb 2009 12:59:58 +0100
From: phcoder <phcoder@gmail.com>
User-Agent: Thunderbird 2.0.0.19 (X11/20090105)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4984E8DE.2090608@gmail.com> <4985F3D2.4010308@gmail.com>
In-Reply-To: <4985F3D2.4010308@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Allow to install in non-default prefixes
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 04 Feb 2009 12:00:06 -0000

Sorry, Changelog entry was wrong:
+2009-02-04  Vladimir Serbinenko  <phcoder@gmail.com>
+
+	Add prefix option for grub-setup
+
+	* util/i386/pc/grub-setup.c (main): Add -p option.
+	(setup): additional argument prefix_dir

Thanks
Vladimir 'phcoder' Serbinenko

phcoder wrote:
> After speaking with daChaac on IRC some problems with patch were 
> identified. Fixed now
> Thanks daChaac.
> phcoder
> 
> phcoder wrote:
>> This patch adds -p option for grub-setup on i386-pc. Without it 
>> install to any prefix different from /boot/grub failed
>> Thank
>> Vladimir 'phcoder' Serbinenko
>>
> 



