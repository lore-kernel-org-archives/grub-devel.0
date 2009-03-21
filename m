Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lkvjp-0006yI-11
	for mharc-grub-devel@gnu.org; Sat, 21 Mar 2009 03:35:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lkvjm-0006vL-9V
	for grub-devel@gnu.org; Sat, 21 Mar 2009 03:35:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lkvjh-0006qp-4E
	for grub-devel@gnu.org; Sat, 21 Mar 2009 03:35:21 -0400
Received: from [199.232.76.173] (port=48913 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lkvjg-0006qZ-QU
	for grub-devel@gnu.org; Sat, 21 Mar 2009 03:35:16 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:51658)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Lkvjg-00081d-Bx
	for grub-devel@gnu.org; Sat, 21 Mar 2009 03:35:16 -0400
Received: by ti-out-0910.google.com with SMTP id y8so795340tia.10
	for <grub-devel@gnu.org>; Sat, 21 Mar 2009 00:35:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=yoqwjD8NcObinMvg+2IXlOfSKMZVP82whGgN+5DMdqM=;
	b=VUrqVy4wfIwBXWTXTCdBxN59v0m7GGygspyYtWVB0s2hlIVdRPyKPe2YBcVTZkJVfC
	+vpiaT4gN8xDBwz7dv49NUD0r63zj63f+2SaE3AT3IsOuvFcRe0/JessFV2aE2DQEaW+
	oceW2KKcxuav5KSuakB2EW2ohkSAWq1ggTbuw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=XTGuQpdFWeQWX3BWG/svhGnMY2fP3u39IP/5Y+aaJnnJ5LCReCdNbfg68xogAIx9+m
	aZmWAgxW8SU8FHeYxS/OSH+lXSFky3RT3ycoF3tnw0e7cBNyFaalGbo1v7c9uM9UZikn
	PEoLAoQBDTzk1GTk0YxS3Ub2X9F2AhZm6b6Dg=
MIME-Version: 1.0
Received: by 10.110.53.14 with SMTP id b14mr1438503tia.49.1237620913138; Sat, 
	21 Mar 2009 00:35:13 -0700 (PDT)
In-Reply-To: <ca0f59980903162247y2a5c5ce2ocac4871b85248550@mail.gmail.com>
References: <ca0f59980903140916i62deb797va96a7b0caee098d7@mail.gmail.com>
	<200903150627.34301.okuji@enbug.org>
	<ca0f59980903142300q2fdd46b4o8cae3373b3325379@mail.gmail.com>
	<1237113198.3490.0.camel@fz.local> <20090315153737.GB24554@thorin>
	<ca0f59980903162247y2a5c5ce2ocac4871b85248550@mail.gmail.com>
Date: Sat, 21 Mar 2009 15:35:13 +0800
Message-ID: <ca0f59980903210035r5cf08e11yd6870ebdab9bb0f9@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Bug fix for ext2.c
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
X-List-Received-Date: Sat, 21 Mar 2009 07:35:23 -0000

Committed.

-- 
Bean


