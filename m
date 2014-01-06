Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W0EJw-00036t-7G
	for mharc-grub-devel@gnu.org; Mon, 06 Jan 2014 12:50:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44015)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lars.kurth.xen@gmail.com>) id 1W0CDB-0003YV-Gk
	for grub-devel@gnu.org; Mon, 06 Jan 2014 10:35:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lars.kurth.xen@gmail.com>) id 1W0CD2-00013Z-Kv
	for grub-devel@gnu.org; Mon, 06 Jan 2014 10:35:29 -0500
Received: from mail-we0-x231.google.com ([2a00:1450:400c:c03::231]:49154)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lars.kurth.xen@gmail.com>) id 1W0CD2-00013R-EH
	for grub-devel@gnu.org; Mon, 06 Jan 2014 10:35:20 -0500
Received: by mail-we0-f177.google.com with SMTP id u56so15429451wes.8
	for <grub-devel@gnu.org>; Mon, 06 Jan 2014 07:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:message-id:date:from:reply-to:user-agent:mime-version:to:cc
	:subject:references:in-reply-to:content-type
	:content-transfer-encoding;
	bh=T4rq/R/mf6WvcdaBTW64dzfB8i1zxKtuDb2ntZCUSuQ=;
	b=vpGeuDrWyZJ7+A+RnPW9MsQuH1GwkFphHF/+1s9ogFb7/gbqEa+xMX9L4O1JQkqyQr
	x36G+wiAowuo3c5kIdefv01UaUDN4cSAfWyNzgR8g8vPyclbu1VLnevN5XbhEt2EyCfZ
	k6m0BKWNq1Vxuwp6FK4oHSCBQa8zTM1vvD6iC9mWlPt47sxLpnt4ckTMtQMSCxZXopS9
	KDJVFWOmFJ/aNer6Ckdgo8VWz4vVpCN7exQ7UYnsjXMG5nC2+72ZSARDsEzAVzivgMuD
	3Jr+j6nIvMqLnY9uINdp/Wne/RwOlWPfPUfdjpKa2BDDxQRVE2V6/XwzXUjfsA0+l6p3
	SjQg==
X-Received: by 10.194.93.3 with SMTP id cq3mr73495791wjb.26.1389022519104;
	Mon, 06 Jan 2014 07:35:19 -0800 (PST)
Received: from [172.16.25.10] ([2.122.219.75])
	by mx.google.com with ESMTPSA id po3sm42885653wjc.3.2014.01.06.07.35.17
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 06 Jan 2014 07:35:17 -0800 (PST)
Sender: Lars Kurth <lars.kurth.xen@gmail.com>
Message-ID: <52CACD34.1050205@xen.org>
Date: Mon, 06 Jan 2014 15:35:16 +0000
From: Lars Kurth <lars.kurth@xen.org>
User-Agent: Mozilla/5.0 (Windows NT 6.1;
	rv:24.0) Gecko/20100101 Thunderbird/24.2.0
MIME-Version: 1.0
To: Ian Campbell <Ian.Campbell@citrix.com>, =?UTF-8?B?VmxhZGltaXIgJ8+GLWNv?=
	=?UTF-8?B?ZGVyL3BoY29kZXInIFNlcmJpbmVua28=?= <phcoder@gmail.com>
Subject: Re: [Xen-devel] pvgrub2 is merged
References: <527EA084.6000706@gmail.com>	<1384360619.29080.0.camel@kazak.uk.xensource.com>	<5283C406.7010708@gmail.com>	<1384418221.7059.30.camel@dagon.hellion.org.uk>	<52A850D4.40900@gmail.com>
	<1386762709.30271.60.camel@kazak.uk.xensource.com>
In-Reply-To: <1386762709.30271.60.camel@kazak.uk.xensource.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::231
X-Mailman-Approved-At: Mon, 06 Jan 2014 12:50:33 -0500
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>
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
X-List-Received-Date: Mon, 06 Jan 2014 15:35:38 -0000

On 11/12/2013 11:51, Ian Campbell wrote:
> On Wed, 2013-12-11 at 12:47 +0100, Vladimir 'φ-coder/phcoder' Serbinenko
> wrote:
>> I can't confirm for 100% now, but I'll be 90-95% at FOSDEM and if I'll
>> be ther I'm ok to give a talk. Is this offer still on the table?
> I'm afraid the deadline for submissions has passed (IIRC it was 1
> December, at least for the virt devroom).
There is a possibility to give an appropriate talk the day before FOSDEM 
at a CentOS DoJo which will be hosted at IBM in Brusseles. I will talk 
to the organizer later today as it is not yet clear what the format of 
the DoJo will be (just talks or a mixture of Hackathon and talks).

Regards
Lars

