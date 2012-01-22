Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rozew-0002Bh-PJ
	for mharc-grub-devel@gnu.org; Sun, 22 Jan 2012 10:48:46 -0500
Received: from eggs.gnu.org ([140.186.70.92]:51421)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Rozet-0002Ba-RX
	for grub-devel@gnu.org; Sun, 22 Jan 2012 10:48:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Rozes-0002Jo-RG
	for grub-devel@gnu.org; Sun, 22 Jan 2012 10:48:43 -0500
Received: from mail-we0-f169.google.com ([74.125.82.169]:33680)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Rozes-0002JZ-Ii
	for grub-devel@gnu.org; Sun, 22 Jan 2012 10:48:42 -0500
Received: by werl4 with SMTP id l4so1878862wer.0
	for <grub-devel@gnu.org>; Sun, 22 Jan 2012 07:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type:content-transfer-encoding;
	bh=czPe0/BvjxosiX1mZdXpYWRFy+kNPoSAx6XJ6pMfRFA=;
	b=MeUDPx/Tdizo/rj/wrE2qA7xFI5j/6zg3jvIy5/E1pZt+JBxYC+K+baHX+cNMYSNiE
	UYqhsUMwa6rv71/6yaosWFgHzjmhaxx8o5v0xr3VJhdWMZFKxteTsJ8uzX14L8ajfFVg
	P9bzgJVGg6qd5H6uIfz+5MVLMyf4Ku1DT4e7c=
Received: by 10.180.101.164 with SMTP id fh4mr10415097wib.0.1327247321919;
	Sun, 22 Jan 2012 07:48:41 -0800 (PST)
Received: from debian.x201.phnet (141-59.203-62.cust.bluewin.ch.
	[62.203.59.141])
	by mx.google.com with ESMTPS id m8sm10197637wia.11.2012.01.22.07.48.39
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 22 Jan 2012 07:48:40 -0800 (PST)
Message-ID: <4F1C2FD5.5050408@gmail.com>
Date: Sun, 22 Jan 2012 16:48:37 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:8.0) Gecko/20120104 Icedove/8.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Restore test for limits.h
References: <4EE922B2.6060002@dell.com>
In-Reply-To: <4EE922B2.6060002@dell.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.169
Cc: Mario Limonciello <mario_limonciello@dell.com>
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
X-List-Received-Date: Sun, 22 Jan 2012 15:48:44 -0000

On 14.12.2011 23:26, Mario Limonciello wrote:
> +2011-12-14  Mario Limonciello<mario_limonciello@dell.com>
> +
> +	* configure.ac: Add back in test for limits.h.
> +
Applied, thanks. Sorry for the delay

-- 
Regards
Vladimir 'φ-coder/phcoder' Serbinenko


