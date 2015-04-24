Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YlX32-0002aH-H2
	for mharc-grub-devel@gnu.org; Fri, 24 Apr 2015 02:25:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44504)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YlX30-0002Zk-Gv
	for grub-devel@gnu.org; Fri, 24 Apr 2015 02:25:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YlX2z-0004R8-FZ
	for grub-devel@gnu.org; Fri, 24 Apr 2015 02:25:10 -0400
Received: from mail-qk0-x22d.google.com ([2607:f8b0:400d:c09::22d]:36453)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YlX2z-0004Qv-Bo
	for grub-devel@gnu.org; Fri, 24 Apr 2015 02:25:09 -0400
Received: by qku63 with SMTP id 63so24509022qku.3
	for <grub-devel@gnu.org>; Thu, 23 Apr 2015 23:25:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=DSSa2IGaQqHUOCBFrhvGR/MAc8+XJ0dvpUZdZhWJLzY=;
	b=c/lMEIoG2QQ2wn/zctnA+IALEWVnklFonknavhETWfyby4vU4EJsDImROt44LElb4W
	3VMHqLvrXGTY/Liwfqjw8RlpgE15eT6dz3fMLlcNwi2z1ewe02Hr0jrEam5GFacCapnn
	pXE/wQ0TVzEEMWDEIqSEVclxy45xb3tBLMjxpGq7nEfJNX5aVbZFvoPDBakHOmWbjCC4
	Gf/TFpGfw8gK7vjNNbVp6U7VIoTiVYrO79CuOSeFV+p6h1iefxYNDFzBI9aYrdwoFQwn
	E3QS21aqiwls2+3V2tj665ySZ3c9iwAe9bL78AYh75lAXlxdfylMk3fcLmDrVt8AI5yv
	mRpw==
MIME-Version: 1.0
X-Received: by 10.55.43.83 with SMTP id r80mr12637875qkh.80.1429856708980;
	Thu, 23 Apr 2015 23:25:08 -0700 (PDT)
Received: by 10.140.142.207 with HTTP; Thu, 23 Apr 2015 23:25:08 -0700 (PDT)
In-Reply-To: <5539C90A.9000608@zytor.com>
References: <C7ACECCE-ACED-44D0-BD29-22D9D8FB9941@jabberwocky.com>
	<55396F5E.7090303@zytor.com>
	<20150424061443.3d80329c@opensuse.site>
	<5539B8C1.4030401@zytor.com>
	<20150424064128.71489695@opensuse.site>
	<5539C90A.9000608@zytor.com>
Date: Fri, 24 Apr 2015 09:25:08 +0300
Message-ID: <CAA91j0Vv5ntaMhTQ5=6Fr4F=3TiqSt+_cuv_aNm7Kg2A7pfmcQ@mail.gmail.com>
Subject: Re: [syslinux] Using memdisk with grub2 and a gzip-compressed ISO
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: "H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c09::22d
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	David Shaw <dshaw@jabberwocky.com>, syslinux@zytor.com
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
X-List-Received-Date: Fri, 24 Apr 2015 06:25:11 -0000

On Fri, Apr 24, 2015 at 7:39 AM, H. Peter Anvin <hpa@zytor.com> wrote:
> On 04/23/2015 08:41 PM, Andrei Borzenkov wrote:
>>
>> CRC+length (in case of gzip) are located immediately after compressed
>> stream. After stream is decompressed you get location where it ends and
>> automatically where length is located.
>>
>
> I know.  One could decompress it twice,

Cannot you incrementally reallocate uncompressed buffer?

> but why?
>
>         -hpa
>

