Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K75EZ-0005LB-Uf
	for mharc-grub-devel@gnu.org; Fri, 13 Jun 2008 05:06:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K75EU-0005J0-CI
	for grub-devel@gnu.org; Fri, 13 Jun 2008 05:06:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K75EQ-0005Hy-Tc
	for grub-devel@gnu.org; Fri, 13 Jun 2008 05:06:04 -0400
Received: from [199.232.76.173] (port=50281 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K75EO-0005Hf-S5
	for grub-devel@gnu.org; Fri, 13 Jun 2008 05:06:02 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:42032)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K75EO-0006b5-BD
	for grub-devel@gnu.org; Fri, 13 Jun 2008 05:06:00 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1219070tia.10
	for <grub-devel@gnu.org>; Fri, 13 Jun 2008 02:05:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type:content-transfer-encoding
	:content-disposition;
	bh=tflvI/egFsFpo4x0iT/ffFeQTczjEjtr7he+QU6rBMs=;
	b=C2chUmhJguYSe0YNrzDRLZZTIDEIj42BQ/81BmkyxzE9SOMJs9HtKVIu1LOoX7Z86f
	By1hKNmY4IziHNcaw5dGacfyeRBPWEFUjczcwfGM6fSimsrWfX+GtzHtYepQJbCQZaLv
	RLFz+w/o8200KGtpF2NOT2TKR0cxPjkbBbjYU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type
	:content-transfer-encoding:content-disposition;
	b=MsVnud7De9YoFRhUjCIRmbm6Aaykh8e6ZRISIZNZ4ljpOUpWDub3XYwiT/59pYIHHn
	pI5JIyJMLQw+4g3tQDWVtxWsSHvz6jPQSL4JkTPEQhu9ouFu271XiVTwQQ5Mra7HpkY/
	5X7M6h9KHZTPtOvemwqh1dD8Sw2VIFtYTSmZM=
Received: by 10.110.15.9 with SMTP id 9mr1506353tio.50.1213347958487;
	Fri, 13 Jun 2008 02:05:58 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 13 Jun 2008 02:05:58 -0700 (PDT)
Message-ID: <ca0f59980806130205g1d54b349o5e110ba6ab57bb13@mail.gmail.com>
Date: Fri, 13 Jun 2008 17:05:58 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Some concern about the journal support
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
X-List-Received-Date: Fri, 13 Jun 2008 09:06:08 -0000

Hi,

I think we need to disable journal sometimes. Tools like grub-setup
and grub-install is run in an active system, that means sectors could
easily end up in the journal. However, journal is a temperately
buffer, space can be reused after a while. In this case, we should
bypass the journal and access the underlying file system directly.
Perhaps we can use a variable like no_journal to control the journal
support, any suggestions ?

-- 
Bean


