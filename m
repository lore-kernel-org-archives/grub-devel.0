Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IXHVL-0001iy-Si
	for mharc-grub-devel@gnu.org; Mon, 17 Sep 2007 10:23:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IXHVK-0001ig-SO
	for grub-devel@gnu.org; Mon, 17 Sep 2007 10:23:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IXHVI-0001hS-D7
	for grub-devel@gnu.org; Mon, 17 Sep 2007 10:23:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IXHVI-0001hL-4o
	for grub-devel@gnu.org; Mon, 17 Sep 2007 10:23:12 -0400
Received: from nz-out-0506.google.com ([64.233.162.235])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <eoin.hennessy@gmail.com>) id 1IXHVI-0004gw-1q
	for grub-devel@gnu.org; Mon, 17 Sep 2007 10:23:12 -0400
Received: by nz-out-0506.google.com with SMTP id f1so839674nzc
	for <grub-devel@gnu.org>; Mon, 17 Sep 2007 07:23:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:sender:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition:x-google-sender-auth;
	bh=bGKes2sYBd3SgqTDxtmVSUW5GrzgFRFjXEs9s5SDVDI=;
	b=F4gkasJrQpqu9u2s7Oxgow7iFJ09lu0uqU2qbCFNfsYONAUobufsU9YfvnEOb6oIOlL3AJkY6ioJTBCohYmnkt3juf9AIWKIdaE946Xq55fyXTxMxCTJItPX6HfKAQhpRx8Tk+EfbPtpYo84DK8gQ/Pxo/CN9YHXEC/yV6pKsWI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:sender:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition:x-google-sender-auth;
	b=iufAeCSlv535kZp8thyIaVU277m34nT/wxLnqiX6tXFkjfGav2rD1lZvTHqD8X7KFYVPrpMj9jr27vh/DlMr4twIeyj028E7yfR8jcweK/M1597kNaDyLjGA1o8EMJz8gFhLPtlPlBqCi57x7nLWarTzf+cyQDK//uz6lb2zGaU=
Received: by 10.114.94.1 with SMTP id r1mr738212wab.1190038989749;
	Mon, 17 Sep 2007 07:23:09 -0700 (PDT)
Received: by 10.114.110.6 with HTTP; Mon, 17 Sep 2007 07:23:09 -0700 (PDT)
Message-ID: <47281e410709170723y490b53abm737fdc1e486b2227@mail.gmail.com>
Date: Mon, 17 Sep 2007 15:23:09 +0100
From: "Eoin Hennessy" <eoin@sdf.lonestar.org>
Sender: eoin.hennessy@gmail.com
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-Google-Sender-Auth: c6853d31cbf4d72c
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Grub2 on a Macbook.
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
X-List-Received-Date: Mon, 17 Sep 2007 14:23:15 -0000

Hello all,

I've been taking a look at grub2 on an EFI Apple Macbook. I've
installed a build from CVS HEAD and I can chainload grub.efi via the
rEFIt loader. When grub loads I'm seeing the 'grub rescue>' command
prompt. As a test, I'd like to chainload OSX's boot.efi using the
'chainloader' command listed at [0] but the command is reported as
'unknown'. I've also tried the instructions at [1] but it allooks like
grub.cfg is being ignored. Perhaps someone could point me in the right
direction.

Thanks,
Eoin

[0] http://grub.enbug.org/CommandList
[1] http://grub.enbug.org/TestingOnEFI


