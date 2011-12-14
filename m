Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RapC8-0005HQ-1O
	for mharc-grub-devel@gnu.org; Wed, 14 Dec 2011 08:48:28 -0500
Received: from eggs.gnu.org ([140.186.70.92]:53946)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RapC1-0005Gv-4m
	for grub-devel@gnu.org; Wed, 14 Dec 2011 08:48:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RapBz-0001tf-VC
	for grub-devel@gnu.org; Wed, 14 Dec 2011 08:48:21 -0500
Received: from mail-ee0-f41.google.com ([74.125.83.41]:60660)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RapBz-0001tC-QM
	for grub-devel@gnu.org; Wed, 14 Dec 2011 08:48:19 -0500
Received: by eekc41 with SMTP id c41so858034eek.0
	for <grub-devel@gnu.org>; Wed, 14 Dec 2011 05:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=qG+C9MMt2R5hRi+W+A2HrM3ZSRNixOrlTeyefYgb+Ms=;
	b=p2rxQnQ/lZB8yPyYcGUU/pyYuJvo1e6L6fSJtfgX3Txux1uOkwNy3n+Nr+OdT3NKGZ
	lVCZpheA1wEZtOOzvhsknEMWp3qdFjl2/S90LvrpPhval+I2C4iAOIROQtZJUtC/vsMH
	pHQePdE5rVU3cg11TQ2+3NfiaYslF8zvwup6E=
Received: by 10.14.32.20 with SMTP id n20mr1516365eea.42.1323870498689;
	Wed, 14 Dec 2011 05:48:18 -0800 (PST)
Received: from debian.x201.phnet (59-232.197-178.cust.bluewin.ch.
	[178.197.232.59])
	by mx.google.com with ESMTPS id t1sm578735eeb.3.2011.12.14.05.48.16
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 14 Dec 2011 05:48:17 -0800 (PST)
Message-ID: <4EE8A91F.30306@gmail.com>
Date: Wed, 14 Dec 2011 14:48:15 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.24) Gecko/20111114 Icedove/3.1.16
MIME-Version: 1.0
To: Paolo Pisati <p.pisati@gmail.com>, 
	The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: Fwd: Mounting an lvm-backed device via FUSE: 100% cpu usage and
	memory exhaustion.
References: <4EE610F5.8070304@gmail.com> <4EE61965.80706@gmail.com>
	<4EE61D05.4090504@gmail.com> <4EE6219D.2020606@gmail.com>
	<4EE65883.2080601@gmail.com> <4EE68D5E.2040705@gmail.com>
	<4EE696C0.5050308@gmail.com> <4EE698B3.4080004@gmail.com>
	<4EE8907A.6080001@gmail.com>
In-Reply-To: <4EE8907A.6080001@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.83.41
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
X-List-Received-Date: Wed, 14 Dec 2011 13:48:26 -0000

On 14.12.2011 13:03, Paolo Pisati wrote:
> first it thinks it's a ufs partition, and then tries zfs: WTF?!?!?
> btw, i've been a freebsd user so this disk might have been formatted as
> ufs in the past but it's lvm+ext3 only now.
Trouble is that after some mkfs tools don't zero-out the signatures. In 
some cases the can be enough of FS remaining to even actually read some 
files. There is no way to easily distinguish which FS is a leftover and 
which is a real one. I recommend clearing signatures. It seems that zfs 
code has a bug, I'll look into it.

-- 
Regards
Vladimir 'φ-coder/phcoder' Serbinenko


