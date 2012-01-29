Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RrUp7-0002aM-6w
	for mharc-grub-devel@gnu.org; Sun, 29 Jan 2012 08:29:37 -0500
Received: from eggs.gnu.org ([140.186.70.92]:41238)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RrUp4-0002aB-1i
	for grub-devel@gnu.org; Sun, 29 Jan 2012 08:29:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RrUox-0000ok-U1
	for grub-devel@gnu.org; Sun, 29 Jan 2012 08:29:33 -0500
Received: from mail-we0-f169.google.com ([74.125.82.169]:64784)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RrUox-0000nU-Oc
	for grub-devel@gnu.org; Sun, 29 Jan 2012 08:29:27 -0500
Received: by wera13 with SMTP id a13so3048148wer.0
	for <grub-devel@gnu.org>; Sun, 29 Jan 2012 05:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=SIthsONlMMyIjkBUAO4AyKd6XzfTUOsNrlyVdqNkbM4=;
	b=GOFg+OGJouHBxliwo2/GBAgBlRnGa/HfiEVYpDebPvRcrUeFj2n0WzhTWNl43o6gLl
	ol2jyRcSYSRQ5AhNK3/WbsfPJGgpE0LrKyKDgzxT76hrCBeoXy8mZYvqoJIbDr9wpmdL
	bybYdQVvbicsLgrY55Nu2Rcw/y2EePLa5fHiU=
Received: by 10.216.131.234 with SMTP id m84mr6966177wei.24.1327843756800;
	Sun, 29 Jan 2012 05:29:16 -0800 (PST)
Received: from debian.x201.phnet (150-1.203-62.cust.bluewin.ch. [62.203.1.150])
	by mx.google.com with ESMTPS id d9sm23809085wiy.2.2012.01.29.05.29.14
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 29 Jan 2012 05:29:15 -0800 (PST)
Message-ID: <4F2549A9.9090004@gmail.com>
Date: Sun, 29 Jan 2012 14:29:13 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:8.0) Gecko/20120104 Icedove/8.0
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: Unify raid and lvm handling
References: <4F240803.70202@gmail.com>
In-Reply-To: <4F240803.70202@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Sun, 29 Jan 2012 13:29:35 -0000

On 28.01.2012 15:36, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Unify RAID and LVM into one unifomr "diskfilter" similar to 
> device-mapper or geom.
>
I went ahead and committed it after running a series of tests and fixing 
few bugs.

-- 
Regards
Vladimir 'φ-coder/phcoder' Serbinenko


