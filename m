Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UiT2h-0006JL-S2
	for mharc-grub-devel@gnu.org; Fri, 31 May 2013 13:23:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51840)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UiT2g-0006Ix-7p
	for grub-devel@gnu.org; Fri, 31 May 2013 13:23:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UiT2f-00062e-9L
	for grub-devel@gnu.org; Fri, 31 May 2013 13:23:06 -0400
Received: from mail-la0-x236.google.com ([2a00:1450:4010:c03::236]:48086)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UiT2f-00061l-2M
	for grub-devel@gnu.org; Fri, 31 May 2013 13:23:05 -0400
Received: by mail-la0-f54.google.com with SMTP id ec20so465733lab.27
	for <grub-devel@gnu.org>; Fri, 31 May 2013 10:23:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	bh=a22aw97FTG9DGCmSsJcPXWy6boULhLiC4ViRSTYGJXs=;
	b=joCgldSeXVbq7yWad96HkJfvfLsr8YVCapA6e0XbW2PIL/aZCLVIF/I8woDndQWwuB
	DWz3v5AdWL3xgkqCsFAO5x+h5Qb5omMEn5INSgx/704gX3bUEnEj2DRq0OsHPEJKILcX
	ZqzgrXNyiztgNk7ot5YbfUAXjZoeodRVqPHXaDs+lU2GyPan1UuTyjz3p3QkxMq13Gzj
	n4VD8ikLi0754RaGQMwlg87FJ+c6F0WKvxxJTCIwdB6klEGaoTIfPIBgnJcLCLIsLfrY
	RF+k3jNua+Gbd8QOkR3FwsSF4MT/on2/lVkvjsqh+qbht4U1Gi+iPrszhJY+uK1wVSEx
	7qDw==
X-Received: by 10.112.154.35 with SMTP id vl3mr6370723lbb.55.1370020984092;
	Fri, 31 May 2013 10:23:04 -0700 (PDT)
Received: from opensuse.site (ppp79-139-160-84.pppoe.spdop.ru. [79.139.160.84])
	by mx.google.com with ESMTPSA id b3sm15759697lbs.8.2013.05.31.10.23.03
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Fri, 31 May 2013 10:23:03 -0700 (PDT)
Date: Fri, 31 May 2013 21:23:03 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: External reference to non-existing "features" manual in grub
	documentation.
Message-ID: <20130531212303.451535e0@opensuse.site>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::236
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
X-List-Received-Date: Fri, 31 May 2013 17:23:07 -0000

grub.texi contains

The list of commands (@pxref{Commands}) are a subset of those supported
for configuration files. Editing commands closely resembles the Bash
command-line (@pxref{Command Line Editing, Bash, Command Line Editing,
features, Bash Features})

Where document "features" comes from? Is it expected to be part of Bash
documentation or was planned to be written as part of grub
documentation set?

