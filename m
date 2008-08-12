Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSjIk-0007bf-DJ
	for mharc-grub-devel@gnu.org; Mon, 11 Aug 2008 22:07:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSjIj-0007a9-Ck
	for grub-devel@gnu.org; Mon, 11 Aug 2008 22:07:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSjIh-0007WA-N0
	for grub-devel@gnu.org; Mon, 11 Aug 2008 22:07:56 -0400
Received: from [199.232.76.173] (port=47355 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSjIh-0007Vy-IS
	for grub-devel@gnu.org; Mon, 11 Aug 2008 22:07:55 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:3483)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <y.volta@gmail.com>) id 1KSjIh-0003vR-BC
	for grub-devel@gnu.org; Mon, 11 Aug 2008 22:07:55 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1089624tia.10
	for <grub-devel@gnu.org>; Mon, 11 Aug 2008 19:07:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:from:to:references
	:in-reply-to:subject:date:mime-version:content-type
	:content-transfer-encoding:x-priority:x-msmail-priority:x-mailer
	:x-mimeole; bh=pqpnqcEw4R+Qo+f3ErCFnEy32KKRibvnhWAen0r5yfk=;
	b=OXuFP+cQup/jjOj+AZlbSw88T3s2efaalwvfRRUYafr2Fy5pmi7JpyXsBc+/UReS+q
	68UMlbgX2A1tcfqnviXB+mLrPd9s5NCcRScVKm9aIUBnUYMWTzvdrcrVVd4zPtZBFnyH
	8GQ+lSyfe7RJKzeVLPkncT1enEp1GCKG5gJk4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:from:to:references:in-reply-to:subject:date:mime-version
	:content-type:content-transfer-encoding:x-priority:x-msmail-priority
	:x-mailer:x-mimeole;
	b=uQ4jPRAuUpI93PVCmkgCmnvxoC8N6TXf8xtlAGatElQdCdpRb3XrSdF+bRPzrj4xme
	WyjzXInv62lANQR5EdBrmJNdwdx919CpiAZ9AYEHhBNkuG5oQpE0TV9gScYg98MjaEXX
	a5/uUW7o0drqC1vZ1ouZmyXEaw4MK8ug4FN5I=
Received: by 10.110.33.15 with SMTP id g15mr10374129tig.54.1218506873422;
	Mon, 11 Aug 2008 19:07:53 -0700 (PDT)
Received: from WINSERVER2008 ( [61.149.156.210])
	by mx.google.com with ESMTPS id 22sm1652954tim.10.2008.08.11.19.07.51
	(version=SSLv3 cipher=RC4-MD5); Mon, 11 Aug 2008 19:07:52 -0700 (PDT)
Message-ID: <E00F1A3E59524B7A9AD1F7DED5A09DF8@WINSERVER2008>
From: "y.volta" <y.volta@gmail.com>
To: <grub-devel@gnu.org>
References: <48a0e742.34062c0a.1348.ffffe488SMTPIN_ADDED@mx.google.com>
In-Reply-To: <48a0e742.34062c0a.1348.ffffe488SMTPIN_ADDED@mx.google.com>
Date: Tue, 12 Aug 2008 10:07:21 +0800
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=original
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Windows Mail 6.0.6001.18000
X-MimeOLE: Produced By Microsoft MimeOLE V6.0.6001.18000
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Is romfs supported in Grub2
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
X-List-Received-Date: Tue, 12 Aug 2008 02:07:57 -0000

romfs is useful for me, so is there any existing mod or functions existed in 
current Grub2?

if no, i'd like to add this mod to Grub2 from previous Grub0.97 patch.

BTW. bean, did you have any plan to translate some grub4dos' functions to 
grub2 in recentlly?

y.volta
-------------------------



