Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1asb3I-0004cd-7b
	for mharc-grub-devel@gnu.org; Tue, 19 Apr 2016 15:11:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50813)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1asb3F-0004Xs-IT
	for grub-devel@gnu.org; Tue, 19 Apr 2016 15:11:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1asb3B-00025d-Dk
	for grub-devel@gnu.org; Tue, 19 Apr 2016 15:11:09 -0400
Received: from mail-io0-x22f.google.com ([2607:f8b0:4001:c06::22f]:35490)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1asb3B-00025Y-8I
	for grub-devel@gnu.org; Tue, 19 Apr 2016 15:11:05 -0400
Received: by mail-io0-x22f.google.com with SMTP id g185so29270721ioa.2
	for <grub-devel@gnu.org>; Tue, 19 Apr 2016 12:11:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to;
	bh=sGtfFc9Hj885rFO0widtZo/soqC80ImwWw8ME2EjBAM=;
	b=PYLgXaG89OUWe7muDFXuLvgcl+ckrpVG78EmO9543UytaSZFMRmjHtyTZsy+FA/fTx
	uR2di75ITEjutYw/f5WCGPEzLaNZ+30ZxZgORlsY5LjeHifQ9erVUqp+K6Z4Gj9EyDL/
	eHk/ILb7U+66RpMfqtP4motjk5/BkHytAqRmgavFz/FJv7hElKIQU0gXYOirDBN437vw
	HR6AdBK+evF3nroPj06PEU4SSqJcCyYQ6lkYPREv5BnekqVMhCiFGIzUfz59sPWH5GfI
	r05lGoDAyJUiMYmQ7iOw4gNWwd3zuq1WWxpPRKS4ReANY01ji+z7jYps6m77K6BDsARh
	QdAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to;
	bh=sGtfFc9Hj885rFO0widtZo/soqC80ImwWw8ME2EjBAM=;
	b=kSGTijsu6bxpprR0Hpdsb/L99/H1MsLfKqv81lxvBTgbkoznO1yxL3wEEfnwamu39T
	qHJDLBXIpPEEp0fOzLgajufi3JFYitXSzpQma+tYvpqdvHERlHl2QNNEdxcj6jD8DWp0
	l5egEi4NoiwJ8pvqLVoGJcBS5apKjkM4T3yd/O+LxcM7L8fiP/TIzczpBINNNpqtlxjY
	gCD3y67458FKG5vd/5hmFQc3IkxVgHX5VoFJ4kyeZUSH0WYTJY4coHccnR2LsbCTtMet
	WSWXm5I+ghUbXbaSWKg4iM44o2UcMTbU9P64Ux8pS8Plze18tqZrtIIXGEdp4NuMuWt7
	oLSA==
X-Gm-Message-State: AOPr4FVm2PRkacSUKKwW173c270jfDQ1AQQmcuGwaiZpLnnIWJGuveFfQKcCqYz7CQO5fS+R2EeK0H8DqakPYQ==
MIME-Version: 1.0
X-Received: by 10.107.147.9 with SMTP id v9mr5197816iod.38.1461093064760; Tue,
	19 Apr 2016 12:11:04 -0700 (PDT)
Received: by 10.107.16.218 with HTTP; Tue, 19 Apr 2016 12:11:04 -0700 (PDT)
Date: Tue, 19 Apr 2016 23:11:04 +0400
Message-ID: <CAA91j0VciCf-59GJAxohMvyzi4zudPuMSZi2dFkE3xOK27=80g@mail.gmail.com>
Subject: error: relocation 0x2 is not module-local on OS X 10.7 using native
	compiler
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::22f
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 19 Apr 2016 19:11:10 -0000

TARGET_OBJ2ELF= sh genmod.sh moddep.lst disk.module
build-grub-module-verifier disk.mod

Input file: disk.mod.tmp.bin, output file: disk.mod.tmp
Converting from Mach-O Little Endian64 to ELF64
Removing leading underscores from symbol names
Changing leading underscores on section names to dot

  0 Debug sections removed
  0 Exception sections removed
 13 Changes in leading underscores on symbol names
  7 Changes in leading characters on section names
  2 Symbol names changed
build-grub-module-verifier: error: relocation 0x2 is not module-local.

