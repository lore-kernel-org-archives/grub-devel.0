Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JypJu-0006Rh-K7
	for mharc-grub-devel@gnu.org; Wed, 21 May 2008 10:29:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JypJs-0006R2-HB
	for grub-devel@gnu.org; Wed, 21 May 2008 10:29:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JypJq-0006Q4-UP
	for grub-devel@gnu.org; Wed, 21 May 2008 10:29:32 -0400
Received: from [199.232.76.173] (port=46348 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JypJq-0006Pn-IX
	for grub-devel@gnu.org; Wed, 21 May 2008 10:29:30 -0400
Received: from nf-out-0910.google.com ([64.233.182.190]:20653)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <niraj17@gmail.com>) id 1JypJq-0004h5-KE
	for grub-devel@gnu.org; Wed, 21 May 2008 10:29:30 -0400
Received: by nf-out-0910.google.com with SMTP id c7so1229806nfi.26
	for <grub-devel@gnu.org>; Wed, 21 May 2008 07:29:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	bh=BXh9o/WaPC9LpzkifCRpEt2TL/O/bAqk1uqpX6z8Dek=;
	b=jSniX70IotDru+CnrTLJWdHjG8rPb2VD4MybW/WObQXdqAcfM5FjSyI1EuvJlq0jbRexkivZk2GuuNxeV/Q42MshQ36LMXj59y7MH2jdnMPAivjbEY1w0PoVRQMPiX0Oz+2hrEeBpC2VjndR2tw24piQmNA9BU74tBXyvMWS35w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=Z2WJdrrqgJTT4O//RyXQedwtgOzAfIchcvd/hTxiqXBJJ02tBN+H925DzvRLWVuxVO37ifTRf1RJRva61Evu8clT6lmW2hckm3ks8i2dKZpAKPWZqiHCGD4kCSLkbEwaZVd+8mW2LLzF69/y491N1JGlmbFXKFC/5f4hWaMnqB4=
Received: by 10.210.16.16 with SMTP id 16mr9393358ebp.41.1211380168695;
	Wed, 21 May 2008 07:29:28 -0700 (PDT)
Received: by 10.210.119.12 with HTTP; Wed, 21 May 2008 07:29:28 -0700 (PDT)
Message-ID: <b82a89170805210729y504c4dc0t9d77ac5e2948b860@mail.gmail.com>
Date: Wed, 21 May 2008 19:59:28 +0530
From: "Niraj kumar" <niraj17@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: ext4 support in grub2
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
X-List-Received-Date: Wed, 21 May 2008 14:29:32 -0000

Hi,

Just wanted to know if anybody is working on supporting ext4 or
are there any patches already?

If there is nothing, maybe I can try something.

-Niraj


