Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S1lOc-0005vv-Ir
	for mharc-grub-devel@gnu.org; Sun, 26 Feb 2012 16:12:42 -0500
Received: from eggs.gnu.org ([208.118.235.92]:43000)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S1lOY-0005oJ-4e
	for grub-devel@gnu.org; Sun, 26 Feb 2012 16:12:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S1lOW-00024M-Py
	for grub-devel@gnu.org; Sun, 26 Feb 2012 16:12:37 -0500
Received: from mail-ee0-f41.google.com ([74.125.83.41]:46496)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S1lOW-00024H-H5
	for grub-devel@gnu.org; Sun, 26 Feb 2012 16:12:36 -0500
Received: by eeke53 with SMTP id e53so1401213eek.0
	for <grub-devel@gnu.org>; Sun, 26 Feb 2012 13:12:35 -0800 (PST)
Received-SPF: pass (google.com: domain of phcoder@gmail.com designates
	10.14.33.204 as permitted sender) client-ip=10.14.33.204; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of phcoder@gmail.com
	designates 10.14.33.204 as permitted sender)
	smtp.mail=phcoder@gmail.com;
	dkim=pass header.i=phcoder@gmail.com
Received: from mr.google.com ([10.14.33.204])
	by 10.14.33.204 with SMTP id q52mr1227507eea.11.1330290755468 (num_hops
	= 1); Sun, 26 Feb 2012 13:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=XiIsF+RgGwn+fFRGyupJ3rsJ+rEYJjBmmNMT8sXpetk=;
	b=sLxm3Lo/LVU+tt++P9PNGE4TxpySntKpFZkVYi74cBvBUM8xZ+2NGiRQLyixZkfc2M
	wB2Go2H2ag5zO3V56pnbFmCD3EKqqMUMTG/ksoKZrdmo6HUl4ZRsII+l5Hi1DxKuyLCo
	4+k+EeKnJ8RUPiaXP2dj+MfEzp1v2tqr5GI3I=
Received: by 10.14.33.204 with SMTP id q52mr930102eea.11.1330290755314;
	Sun, 26 Feb 2012 13:12:35 -0800 (PST)
Received: from debian.x201.phnet (51-234.197-178.cust.bluewin.ch.
	[178.197.234.51])
	by mx.google.com with ESMTPS id n52sm49583343eea.5.2012.02.26.13.12.33
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 26 Feb 2012 13:12:34 -0800 (PST)
Message-ID: <4F4AA03F.4090504@gmail.com>
Date: Sun, 26 Feb 2012 22:12:31 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:8.0) Gecko/20120216 Icedove/8.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH V3 1/3] Update the Linux boot protocol
References: <1328720102-4914-1-git-send-email-mjg@redhat.com>
	<4F32CE6D.5090703@gmail.com>
	<CAMPnHXy1ySARkN4pPWAkvD5zx3Gcj2V5CnrsiruPo0_rtVnjpg@mail.gmail.com>
In-Reply-To: <CAMPnHXy1ySARkN4pPWAkvD5zx3Gcj2V5CnrsiruPo0_rtVnjpg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Sun, 26 Feb 2012 21:12:39 -0000

On 26.02.2012 22:01, Keshav P R wrote:
> Status of this patch in grub2 v2.00 code freeze?
I have written what have to be fixed first.
And one thing: your idea to put into distro a patch which has known 
serious issues that have to be resolved was a very bad one.

-- 
Regards
Vladimir 'φ-coder/phcoder' Serbinenko


