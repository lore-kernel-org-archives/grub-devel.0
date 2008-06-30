Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KDBTt-0005Hc-A0
	for mharc-grub-devel@gnu.org; Mon, 30 Jun 2008 00:59:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KDBTr-0005Fw-Kn
	for grub-devel@gnu.org; Mon, 30 Jun 2008 00:59:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KDBTq-0005EC-Fl
	for grub-devel@gnu.org; Mon, 30 Jun 2008 00:59:11 -0400
Received: from [199.232.76.173] (port=48553 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KDBTq-0005E1-Bp
	for grub-devel@gnu.org; Mon, 30 Jun 2008 00:59:10 -0400
Received: from ag-out-0708.google.com ([72.14.246.250]:60601)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KDBTq-0003Ms-Bt
	for grub-devel@gnu.org; Mon, 30 Jun 2008 00:59:10 -0400
Received: by ag-out-0708.google.com with SMTP id 31so6013977agc.10
	for <grub-devel@gnu.org>; Sun, 29 Jun 2008 21:59:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=MPDykh/NVhAbDYPoZmQOo78IGZjx5TOxxs6Hcm9y/a0=;
	b=LFQU/cUcma8b6uuyTLCpMUJg58DvWuPXua8hNg0I2VEMrNHwTfcr72dpcfc70MbYlb
	YMWr4V5lTemYHTAZyiO7njErxSw+tGSZYFceh+0J+lDNyDUT/ItmANSNj7Ysd7A1VOpT
	YmoihO06trCswSy0OEJalM1K9WXa2T1bNcucM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=lBKzc3ORVlPuH1Md3IjFEvouCxN/Ttp6mKYQhU+Hpm1buMFQJd+XaULAXw3DQEjojW
	YjuSjc9X4CTV7WMHdb3RjPV4+xblc9PrAvqYX2j5LGYdQz/v08qjStBLA3Rw2gHs9pFF
	E0XxJChKLwf89W8hle9O+O6o7cEORsE7mo2Yg=
Received: by 10.110.68.4 with SMTP id q4mr4147207tia.41.1214801948204;
	Sun, 29 Jun 2008 21:59:08 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 29 Jun 2008 21:59:08 -0700 (PDT)
Message-ID: <ca0f59980806292159v6bbadf33lb57e2a494b55cf09@mail.gmail.com>
Date: Mon, 30 Jun 2008 12:59:08 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <g48s44$2kv$1@ger.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <90305c1d0806290529x3b2b3fbcg4e681074cd3bc178@mail.gmail.com>
	<g48s44$2kv$1@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: New developer available :)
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
X-List-Received-Date: Mon, 30 Jun 2008 04:59:11 -0000

On Mon, Jun 30, 2008 at 4:43 AM, walt <w41ter@gmail.com> wrote:
> Collin Gregory wrote:
>>
>> Hello everyone,
>>
>> My name is Greg and i'm a french developper. I'm very interested in
>> helping for the grub 2 development. My skills are C++ , C and assembly,
>> i'm using linux for 6 years now and i'm sure i can help, if you would
>> agree to !...
>
> Hi Greg,
>
> I have an idea for your consideration.  I'm using grub4dos because
> grub2 won't (yet) boot a floppy image or chainload Vista's bootmgr.
> If you would merge those functions from grub4dos into grub2 I'd be
> grateful.

Hi,

Well, you can actually achieve these function with some external
tools. Using memdisk, you can emulate a floppy/harddisk image, and
with loadbin, you can chainload ntldr/bootmgr/grldr/stage2, etc.

-- 
Bean


