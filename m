Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UTqHG-0005Tp-2T
	for mharc-grub-devel@gnu.org; Sun, 21 Apr 2013 05:09:42 -0400
Received: from eggs.gnu.org ([208.118.235.92]:38233)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UTqHD-0005SX-8f
	for grub-devel@gnu.org; Sun, 21 Apr 2013 05:09:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UTqHA-00020Z-D4
	for grub-devel@gnu.org; Sun, 21 Apr 2013 05:09:39 -0400
Received: from mail-lb0-f176.google.com ([209.85.217.176]:39658)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UTqHA-0001xO-5f
	for grub-devel@gnu.org; Sun, 21 Apr 2013 05:09:36 -0400
Received: by mail-lb0-f176.google.com with SMTP id y8so4792349lbh.21
	for <grub-devel@gnu.org>; Sun, 21 Apr 2013 02:09:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=2LNPK1haddEshevUtsGxzQx0TdwCKC7AkgCI4AgwpI4=;
	b=l4cd3WTeni6DAngKEyGKBlwTzRBqq+/+Hje3JAsTY6Pk6RLw92eYJFJ5i4LX+NDNYo
	ILTp0kQLnTzXarfCFaOPupXP+R/qn2BiexaS1FaPfVWQLVTFeAMR1dPpPjJil8J7A5Zi
	JxJAb56DJ4AAaw/jl6gRec7MYWlohxwqh4uNcfxQenqTkENgW5DnXBB09hRfLDPaWMN9
	2YTFecbQxCnmhXAzh32Pz6lQWFK9YpwXEuU0X+IDQFQNXLcrJHVqCvhkfRjyw+dA/5+5
	LzNCEEvz3QPDcWvbNjgeOdayhHSZFyTtzE6gN7jJMyUWFAFqIHyrAtC9WxuGq1AZP15T
	Oy1A==
X-Received: by 10.152.4.100 with SMTP id j4mr11144218laj.14.1366535374659;
	Sun, 21 Apr 2013 02:09:34 -0700 (PDT)
Received: from opensuse.site ([94.29.72.160])
	by mx.google.com with ESMTPS id m9sm8578648lbm.3.2013.04.21.02.09.33
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sun, 21 Apr 2013 02:09:34 -0700 (PDT)
Date: Sun, 21 Apr 2013 13:09:31 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: grub stack size limit?
Message-ID: <20130421130931.76e845f5@opensuse.site>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.14; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.217.176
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
X-List-Received-Date: Sun, 21 Apr 2013 09:09:40 -0000

Are there limits for stack size used in grub? I.e. is allocation of
several KB on stack acceptable or it should go into heap in this case?

