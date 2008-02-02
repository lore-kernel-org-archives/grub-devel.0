Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JLJN7-0006uC-N8
	for mharc-grub-devel@gnu.org; Sat, 02 Feb 2008 09:29:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JLJN6-0006tg-4g
	for grub-devel@gnu.org; Sat, 02 Feb 2008 09:29:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JLJN4-0006t5-KK
	for grub-devel@gnu.org; Sat, 02 Feb 2008 09:29:31 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JLJN4-0006t0-HK
	for grub-devel@gnu.org; Sat, 02 Feb 2008 09:29:30 -0500
Received: from ti-out-0910.google.com ([209.85.142.188])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JLJN2-00018M-WD
	for grub-devel@gnu.org; Sat, 02 Feb 2008 09:29:30 -0500
Received: by ti-out-0910.google.com with SMTP id a20so21803tia.10
	for <grub-devel@gnu.org>; Sat, 02 Feb 2008 06:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	bh=QaEvBKX78YwFIhLVt/e5/i7g5FhVDYNKaLlK48YMRXA=;
	b=VuD4eTIle10pf3prOCstE3+4aa5Whm2VAJmgQm0h+EYKK6YSx0V8IQ+nDaACifPFjzhXMnvUO+kS47/KfRzu/8SDf1EchLTJr+m3L5AycN/HddNbbAE6ekpV2A++MPH11Te3V3uXLW4QVNvDj1F5hAk2y8oMXjlwBpZwHlXLj6Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=EdRdRI2J2kY9tMYibrfgY8hSYFuREzRghyPYjkyqSsW0dJrpM7yTs5WI+g0J97VhxwtxiFZn5pd2hX+TkwSjqJ2oEpttyWyYS00yjZuO3QjVNY4Ii6rfC+0onPgPPYmal8sYH79HWXHAWBGsJAReayN9eJPccK0OeVoB+SEImWg=
Received: by 10.110.10.11 with SMTP id 11mr2692266tij.3.1201962560277;
	Sat, 02 Feb 2008 06:29:20 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Sat, 2 Feb 2008 06:29:20 -0800 (PST)
Message-ID: <ca0f59980802020629j501bf865l3065087545e73c66@mail.gmail.com>
Date: Sat, 2 Feb 2008 22:29:20 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Move os dependent code to a separate file ?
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
X-List-Received-Date: Sat, 02 Feb 2008 14:29:32 -0000

Hi,

i can see that there are linux specific code in util/biosdisk.c,
perhaps we should move them to a separate file such as util/osdep.c ?

-- 
Bean


