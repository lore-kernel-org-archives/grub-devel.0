Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IsDvO-0007n0-Dk
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2007 03:48:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IsDvM-0007mm-UF
	for grub-devel@gnu.org; Wed, 14 Nov 2007 03:48:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IsDvL-0007mO-C9
	for grub-devel@gnu.org; Wed, 14 Nov 2007 03:48:39 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IsDvL-0007mL-6e
	for grub-devel@gnu.org; Wed, 14 Nov 2007 03:48:39 -0500
Received: from rv-out-0910.google.com ([209.85.198.191])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oleg.strikov@gmail.com>) id 1IsDvK-0005bO-RR
	for grub-devel@gnu.org; Wed, 14 Nov 2007 03:48:39 -0500
Received: by rv-out-0910.google.com with SMTP id c27so95775rvf
	for <grub-devel@gnu.org>; Wed, 14 Nov 2007 00:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=qLUG3ZEQv2E6txJ9fn/+1n9JwNJ8XE5o3ZGK6KP2bI8=;
	b=OEfJJKf1hrOFyYnE6SBilmtHG9NjDK7stFUUSIvhf+chU31YI6Z3FxKuR2NPg92aUCZYPYklKI82oZBWaO3GsgECQHr0eo340+ffX/c0TTUqXbCjMCp6dgxx1Csv/ovlK5SZ1Kfv4pNeV7QXNEt7n8qeSisMyUWz6v/7EqanmbA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=Fk0oOVzMPjEwZzFtmGkgs2j9blKLsZH3yhpkNPeTI+rO7lQgmk1yVo3in9pIh0bOqwlwt14dOLKL0J3ko6ATSenOA7QZEcu4li80D4VblscGCOrddMi1U4dJHvZmIGtxD0n4G1aGPZ1/XgBp7kXPYVRUV45zsTUnhFhrgNsZZQM=
Received: by 10.141.171.6 with SMTP id y6mr3331663rvo.1195030117032;
	Wed, 14 Nov 2007 00:48:37 -0800 (PST)
Received: by 10.140.191.10 with HTTP; Wed, 14 Nov 2007 00:48:36 -0800 (PST)
Message-ID: <94a0ccbc0711140048x6805b54bm8725930c65a9a4d3@mail.gmail.com>
Date: Wed, 14 Nov 2007 11:48:36 +0300
From: "Oleg Strikov" <oleg.strikov@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_2425_14188918.1195030117016"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: HOWTO needed: how to add my own module to making list?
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
X-List-Received-Date: Wed, 14 Nov 2007 08:48:41 -0000

------=_Part_2425_14188918.1195030117016
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Good day!
Ive created my own grub file validation module, but I can only make it by
renaming to standart "hello module" :(

What ive done:
1) add my module source into ./commands folder
2) add validate.mod to pkgdata_MODULES (common.rmk)
3) add some template data
    # For validate.mod.
    validate_mod_SOURCES = commands/validate.c
    validate_mod_CFLAGS = $(COMMON_CFLAGS)
    validate_mod_LDFLAGS = $(COMMON_LDFLAGS)
to the same file

What point ive forgotten?

Thanks!

------=_Part_2425_14188918.1195030117016
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Good day!<br>Ive created my own grub file validation module, but I can only make it by renaming to standart &quot;hello module&quot; :(<br><br>What ive done:<br>1) add my module source into ./commands folder<br>2) add validate.mod
 to pkgdata_MODULES (common.rmk)<br>3) add some template data<br>&nbsp;&nbsp;&nbsp; # For validate.mod.<br>&nbsp;&nbsp;&nbsp; validate_mod_SOURCES = commands/validate.c<br>&nbsp;&nbsp;&nbsp; validate_mod_CFLAGS = $(COMMON_CFLAGS)<br>&nbsp;&nbsp;&nbsp; validate_mod_LDFLAGS = $(COMMON_LDFLAGS)
<br>to the same file<br><br>What point ive forgotten?<br><br>Thanks!<br>

------=_Part_2425_14188918.1195030117016--


