Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S1ljw-0001KS-Ez
	for mharc-grub-devel@gnu.org; Sun, 26 Feb 2012 16:34:44 -0500
Received: from eggs.gnu.org ([208.118.235.92]:51789)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S1lju-0001JB-8k
	for grub-devel@gnu.org; Sun, 26 Feb 2012 16:34:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S1ljs-0005G6-Kq
	for grub-devel@gnu.org; Sun, 26 Feb 2012 16:34:42 -0500
Received: from mail-ey0-f169.google.com ([209.85.215.169]:42144)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S1ljs-0005Fv-Dq
	for grub-devel@gnu.org; Sun, 26 Feb 2012 16:34:40 -0500
Received: by eaag11 with SMTP id g11so1811453eaa.0
	for <grub-devel@gnu.org>; Sun, 26 Feb 2012 13:34:39 -0800 (PST)
Received-SPF: pass (google.com: domain of phcoder@gmail.com designates
	10.14.125.14 as permitted sender) client-ip=10.14.125.14; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of phcoder@gmail.com
	designates 10.14.125.14 as permitted sender)
	smtp.mail=phcoder@gmail.com;
	dkim=pass header.i=phcoder@gmail.com
Received: from mr.google.com ([10.14.125.14])
	by 10.14.125.14 with SMTP id y14mr1479812eeh.5.1330292079321 (num_hops
	= 1); Sun, 26 Feb 2012 13:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=pFKH7E2yhwTd2r3st8J/vxTnbadcznljj2PO5mDMyxI=;
	b=VR6JH1g4dCn02gzeIf6duUUckMtZd3LAye7oWu/8ljf6bxXGNvIrbkKuH4UujDLOKf
	eRrUghaNSQh5rzFCElFdL4EFIo53Ywo/yEZiC9mbIUc5+RBEMb/8kT69a9zKLKGLxtyP
	m9sD+MmNqcrZOWSJG13Oc6iiJccdklsHG12Ec=
Received: by 10.14.125.14 with SMTP id y14mr1114243eeh.5.1330292079206;
	Sun, 26 Feb 2012 13:34:39 -0800 (PST)
Received: from debian.x201.phnet (51-234.197-178.cust.bluewin.ch.
	[178.197.234.51])
	by mx.google.com with ESMTPS id r5sm37427668eef.6.2012.02.26.13.34.37
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 26 Feb 2012 13:34:38 -0800 (PST)
Message-ID: <4F4AA56B.3060805@gmail.com>
Date: Sun, 26 Feb 2012 22:34:35 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:8.0) Gecko/20120216 Icedove/8.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH V3 1/3] Update the Linux boot protocol
References: <1328720102-4914-1-git-send-email-mjg@redhat.com>
	<4F32CE6D.5090703@gmail.com>
	<CAMPnHXy1ySARkN4pPWAkvD5zx3Gcj2V5CnrsiruPo0_rtVnjpg@mail.gmail.com>
	<4F4AA03F.4090504@gmail.com>
	<CAMPnHXz59ooZqGOciCPsc99VaVE_jvx5-fqtA2XxBg1S1+as9Q@mail.gmail.com>
In-Reply-To: <CAMPnHXz59ooZqGOciCPsc99VaVE_jvx5-fqtA2XxBg1S1+as9Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.215.169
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
X-List-Received-Date: Sun, 26 Feb 2012 21:34:43 -0000

On 26.02.2012 22:18, Keshav P R wrote:
> I am asking about 'this' patch (patch 1/3) alone.
'This' patch by itself has no effect.

-- 
Regards
Vladimir 'φ-coder/phcoder' Serbinenko


