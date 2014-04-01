Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WV2TM-0003rA-T0
	for mharc-grub-devel@gnu.org; Tue, 01 Apr 2014 13:27:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43517)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WV2TF-0003be-Ab
	for grub-devel@gnu.org; Tue, 01 Apr 2014 13:27:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WV2T4-0005Nr-VI
	for grub-devel@gnu.org; Tue, 01 Apr 2014 13:27:33 -0400
Received: from mail-la0-x22b.google.com ([2a00:1450:4010:c03::22b]:61551)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WV2T4-0005Lt-OB
	for grub-devel@gnu.org; Tue, 01 Apr 2014 13:27:22 -0400
Received: by mail-la0-f43.google.com with SMTP id e16so7380026lan.30
	for <grub-devel@gnu.org>; Tue, 01 Apr 2014 10:27:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=EI3vo8yaJv9MLst9e0HRW60gkRBWJhofKwYO4AKfYU4=;
	b=XcpI0vL6rhJBod5pgIB19ereRXo0ovp5qom9Q6G7wJwrdiDi1ToydUivt7VwT8YV+R
	p1PldwTcJy1W93pexQrRsGagE7puCyvVZ4blNoCj6K8d5N/X5AVhgA7MtwcSQJMa+PYp
	TpawcEv+Lgtc0e6AcRmJAGJBFepgmFG/D8bfUkeX/bA24JkzjXKFRxoPJlqsJZyaCbG1
	MBHetbMiaUgaF+BG0EBAN26fL/IwMSzdSVXO8N6iM7kvIhIcEj5miWbTlCvxuo4sch3H
	HtL3nnJF2b50ZH3EJT8TxgQWrG92pk70oF8GPTPRfnbeppoOaHaspQ89HVlKT2r0oXqo
	4KEw==
X-Received: by 10.112.56.148 with SMTP id a20mr1728547lbq.44.1396373241697;
	Tue, 01 Apr 2014 10:27:21 -0700 (PDT)
Received: from opensuse.site (ppp37-190-15-130.pppoe.spdop.ru. [37.190.15.130])
	by mx.google.com with ESMTPSA id u4sm17664985laj.2.2014.04.01.10.27.20
	for <multiple recipients>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 01 Apr 2014 10:27:21 -0700 (PDT)
Date: Tue, 1 Apr 2014 21:27:19 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC PATCH 11/23] Fix powerpc setjmp/longjmp 64bit issues
Message-ID: <20140401212719.30c3d1f9@opensuse.site>
In-Reply-To: <1393439482-20341-12-git-send-email-linuxram@us.ibm.com>
References: <1393439482-20341-1-git-send-email-linuxram@us.ibm.com>
	<1393439482-20341-12-git-send-email-linuxram@us.ibm.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22b
Cc: tlfalcon@linux.vnet.ibm.com, tbberry@us.ibm.com, anton@au1.ibm.com,
	linuxram@us.ibm.com, tonyb@au1.ibm.com, Anton Blanchard <anton@samba.org>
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
X-List-Received-Date: Tue, 01 Apr 2014 17:27:39 -0000

В Wed, 26 Feb 2014 10:31:10 -0800
Ram Pai <linuxram@us.ibm.com> пишет:

> From: Anton Blanchard <anton@samba.org>
> 
>  Fix powerpc setjmp/longjmp 64bit issues
> 
> Signed-off-by: Ram Pai <linuxram@us.ibm.com>
> From:  Anton Blanchard <anton@samba.org>
> ---
>  grub-core/lib/powerpc/setjmp.S | 94 +++++++++++++++++++++++-------------------
>  1 file changed, 52 insertions(+), 42 deletions(-)
> 
> diff --git a/grub-core/lib/powerpc/setjmp.S b/grub-core/lib/powerpc/setjmp.S
> index 716b563..51fcae9 100644
> --- a/grub-core/lib/powerpc/setjmp.S
> +++ b/grub-core/lib/powerpc/setjmp.S
> @@ -25,33 +25,43 @@ GRUB_MOD_LICENSE "GPLv3+"
>  
>  	.text
>  
> +#if defined( __powerpc64__ ) || defined( __powerpc64le__ )

Where is __powerpc64__ defined? Your previous patch adds only
__powerpc64le__ and it does exist in current code as well?

