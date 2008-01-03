Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JAPZb-0008Mv-DF
	for mharc-grub-devel@gnu.org; Thu, 03 Jan 2008 07:53:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JAPZa-0008Mm-Ig
	for grub-devel@gnu.org; Thu, 03 Jan 2008 07:53:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JAPZY-0008MS-Gk
	for grub-devel@gnu.org; Thu, 03 Jan 2008 07:53:21 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JAPZY-0008MP-DU
	for grub-devel@gnu.org; Thu, 03 Jan 2008 07:53:20 -0500
Received: from py-out-1112.google.com ([64.233.166.182])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JAPZY-0002BG-9n
	for grub-devel@gnu.org; Thu, 03 Jan 2008 07:53:20 -0500
Received: by py-out-1112.google.com with SMTP id u52so8661746pyb.1
	for <grub-devel@gnu.org>; Thu, 03 Jan 2008 04:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=UyTbAYXEBz1gE4HDMskiGaw9p+4SM7BcpPpCG2OiR48=;
	b=bylIQOoRQkMqzdz3Rq0+yqmUk2exw59aqFFppwrT+9JwYs54NxbcXzIwPbqS5NIvoP8rx4Id1FawP+/X3ESEYSouxisgWgBu3RUw0ry7CmdfPurPv21olF5Rh1Tu+NZ1fXscO9zX0MHCt7p3E2Mhqg1bv1tDy2qYxVzzT0Io59g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=RyCt2E0JNiGl83m7W0tBeLTSPZFqcKGpYNuXRjEGga3RgqLkdwLj22TE3oBzeGiV7u8ju2SiVZNgU9AlZU2ZTOgMnpxA9JMRlsXTq6BvyJbERsdZiK/O55FX/k+hy7y9H1VmeW8pCCKPn5ug+dWcKEkMMYwrvfuqunu0qGd3VD0=
Received: by 10.35.69.11 with SMTP id w11mr10899272pyk.60.1199364799219;
	Thu, 03 Jan 2008 04:53:19 -0800 (PST)
Received: by 10.35.76.20 with HTTP; Thu, 3 Jan 2008 04:53:19 -0800 (PST)
Message-ID: <ca0f59980801030453k3a4f83e4na7141aa5f51a17a9@mail.gmail.com>
Date: Thu, 3 Jan 2008 20:53:19 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080103113532.GA6358@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980708030906i186b920ch260f55fb14a4c31a@mail.gmail.com>
	<ca0f59980711190223p49d1f00fn5437f05393e8f77f@mail.gmail.com>
	<ca0f59980712310859x4e852e5cvf30ec1b3daac3293@mail.gmail.com>
	<200801030019.24885.okuji@enbug.org>
	<ca0f59980801030049w7afb992dk2c06ac8499cb8702@mail.gmail.com>
	<20080103113532.GA6358@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Transparent decompression with file system filter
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
X-List-Received-Date: Thu, 03 Jan 2008 12:53:22 -0000

On Jan 3, 2008 7:35 PM, Robert Millan <rmh@aybabtu.com> wrote:
> How does grub_zfile_open differ from grub_gzfile_open ?

grub_gzfile_open only handle gzip file, while grub_zfile_open handle
compressed file in general. when module like gzio starts, it register
a structure that grub_zfile_open would use to call the decompression
routine. the binding is dynamic, the modules that use grub_zfile_open
doesn't depend on the specific decompression module.

-- 
Bean


