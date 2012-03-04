Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S3zuC-0004oK-2n
	for mharc-grub-devel@gnu.org; Sat, 03 Mar 2012 20:06:32 -0500
Received: from eggs.gnu.org ([208.118.235.92]:43043)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S3zu9-0004ni-6h
	for grub-devel@gnu.org; Sat, 03 Mar 2012 20:06:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S3zu7-0004kr-BH
	for grub-devel@gnu.org; Sat, 03 Mar 2012 20:06:28 -0500
Received: from mail-ee0-f41.google.com ([74.125.83.41]:33090)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S3zu7-0004kn-1k
	for grub-devel@gnu.org; Sat, 03 Mar 2012 20:06:27 -0500
Received: by eeke53 with SMTP id e53so1095514eek.0
	for <grub-devel@gnu.org>; Sat, 03 Mar 2012 17:06:24 -0800 (PST)
Received-SPF: pass (google.com: domain of phcoder@gmail.com designates
	10.213.34.201 as permitted sender) client-ip=10.213.34.201; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of phcoder@gmail.com
	designates 10.213.34.201 as permitted sender)
	smtp.mail=phcoder@gmail.com;
	dkim=pass header.i=phcoder@gmail.com
Received: from mr.google.com ([10.213.34.201])
	by 10.213.34.201 with SMTP id m9mr724770ebd.216.1330823184794 (num_hops
	= 1); Sat, 03 Mar 2012 17:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type:content-transfer-encoding;
	bh=AXMe2RQuYJJSz41LPALtxaNaBcLXGaMuMcoM2Ogvrz4=;
	b=whIMtKx+hCI1LuOqC0M1BprZzZAnZXW5AO6V+uAoAmDMUvnRKK4tMJEUpIF2hrBWNk
	ti1YfK20hz0RsKYEsSBOymqdxMgByADf+XzCmsYi/DiO0bGLOSUhdamiEaP1kSTL6t7f
	4Dnu0k2ZSgDAGwnXQ3vjqLZdRMTxCnnrh/gXtTcGbhvVSedLWIs1hCnpRCsnUT6LXFB5
	mXRatHMa02lyQLBDVmDBaGzH61q15gr8LMetfSKH6qGYzQik/s3KtDj+sMb0DRUb0roR
	H+dd2J5TUKo+49fNUN4289jqOoPI2jgv/ODOUUeZN11ypbj9gT+x6l59hPZLybes3w/D
	t5Qg==
Received: by 10.213.34.201 with SMTP id m9mr550186ebd.216.1330823184679;
	Sat, 03 Mar 2012 17:06:24 -0800 (PST)
Received: from debian.x201.phnet (127-109.62-81.cust.bluewin.ch.
	[81.62.109.127])
	by mx.google.com with ESMTPS id o11sm32808098eef.4.2012.03.03.17.06.21
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 03 Mar 2012 17:06:22 -0800 (PST)
Message-ID: <4F52C00C.1000602@gmail.com>
Date: Sun, 04 Mar 2012 02:06:20 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:8.0) Gecko/20120216 Icedove/8.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: UEFI Boot with Grub-Experimental
References: <3939aba7614d81ab0dbb3b1cd5d35caa@mail.hyarros.com>
	<20100630094029.GN21862@riva.ucam.org>
	<ffe9d336f3776bde4f4cd8213afe4a74@mail.hyarros.com>
In-Reply-To: <ffe9d336f3776bde4f4cd8213afe4a74@mail.hyarros.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.83.41
Cc: stephen@hyarros.com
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
X-List-Received-Date: Sun, 04 Mar 2012 01:06:30 -0000

On 30.06.2010 19:10, stephen@hyarros.com wrote:
> GOP info:
> List of video modes:
> 0: 1024 x 768, bitonly, scan line 1024
> Current mode: 0
"bitonly" is a fancy way of telling "useless". Now GRUB ignores the GOP 
interfaces like this. Some EFI versions have several GOP interfaces and 
hopefully GRUB will pick up another one. If EFI doesn't you need some 
modeset drivers in Linux

-- 
Regards
Vladimir 'φ-coder/phcoder' Serbinenko


