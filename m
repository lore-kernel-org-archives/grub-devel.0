Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JMWnH-0002eT-V0
	for mharc-grub-devel@gnu.org; Tue, 05 Feb 2008 18:01:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JMWnG-0002dl-9x
	for grub-devel@gnu.org; Tue, 05 Feb 2008 18:01:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JMWnB-0002cd-61
	for grub-devel@gnu.org; Tue, 05 Feb 2008 18:01:33 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JMWnA-0002ca-Ut
	for grub-devel@gnu.org; Tue, 05 Feb 2008 18:01:29 -0500
Received: from hs-out-0708.google.com ([64.233.178.244]
	helo=hs-out-2122.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pkoukousoulas@gmail.com>) id 1JMWnA-0003lE-EL
	for grub-devel@gnu.org; Tue, 05 Feb 2008 18:01:28 -0500
Received: by hs-out-2122.google.com with SMTP id j58so2046686hsj.10
	for <grub-devel@gnu.org>; Tue, 05 Feb 2008 15:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=OwIdJ/q9wwFjZoUzFFnCwfULgbXeRDbIyvdgvpqj6Lg=;
	b=xbNtIsniXi8XJ476AZaud0WyOZusgY01v9kwJW7w6GhG1UpY7LBxWKUSZX8LyAmnY3VcCy54EpX/e6jr4jbOKiAfRNvgU8jv1fi1OLna+M+LDcWUAxxLs1xQHtlMOnJf9vrOYtnsCuC3afVcRJC+M+wtviD67oAwmXIwUax08uA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=T4s2rh6utIFJyWiSuYEuCPQyaFaQM8Qx3geuOMBogAeeQaliPcVeTsDUPDumA1ZvZEleizS4sUn7hRhWCIuca3fvM/6ADsu1jwBdxfzggn7DjXtd5fw8yES1e+fPC2rRbtIwmBqx5VokSMgVFqNxVkNKg7p08N6LnedOwBVaWfQ=
Received: by 10.100.152.19 with SMTP id z19mr2701686and.56.1202252487742;
	Tue, 05 Feb 2008 15:01:27 -0800 (PST)
Received: by 10.100.242.7 with HTTP; Tue, 5 Feb 2008 15:01:27 -0800 (PST)
Message-ID: <bc8c1be60802051501t439fd7e9pca9e9700c4c34d61@mail.gmail.com>
Date: Wed, 6 Feb 2008 01:01:27 +0200
From: "Pantelis Koukousoulas" <pkoukousoulas@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_15167_174364.1202252487735"
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6 (Google crawlbot)
Subject: Re:[PATCH] udf filesystem driver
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
X-List-Received-Date: Tue, 05 Feb 2008 23:01:34 -0000

------=_Part_15167_174364.1202252487735
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi!

This small patch (on top of yours) makes grub2 compile for me
with --enable-grub-fstest

< util/grub-fstest.c_DEPENDENCIES = grub_fstest_init.h
---
> util/grub-fstest.c_DEPENDENCIES = grub_fstest_init.h grub_script.tab.h


Pantelis

------=_Part_15167_174364.1202252487735
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi!<br><br>This small patch (on top of yours) makes grub2 compile for me<br>with --enable-grub-fstest<br><br>&lt; util/grub-fstest.c_DEPENDENCIES = grub_fstest_init.h<br>---<br>&gt; util/grub-fstest.c_DEPENDENCIES = grub_fstest_init.h grub_script.tab.h<br>
<br><br>Pantelis<br>

------=_Part_15167_174364.1202252487735--


