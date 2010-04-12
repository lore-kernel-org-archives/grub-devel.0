Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O1ON4-0004b4-Lz
	for mharc-grub-devel@gnu.org; Mon, 12 Apr 2010 14:28:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O1OMz-0004Vo-7t
	for grub-devel@gnu.org; Mon, 12 Apr 2010 14:28:25 -0400
Received: from [140.186.70.92] (port=32818 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O1OMt-000476-9c
	for grub-devel@gnu.org; Mon, 12 Apr 2010 14:28:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1O1OKv-00025m-F5
	for grub-devel@gnu.org; Mon, 12 Apr 2010 14:26:19 -0400
Received: from mail-bw0-f223.google.com ([209.85.218.223]:37356)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1O1OKv-00025Z-8U
	for grub-devel@gnu.org; Mon, 12 Apr 2010 14:26:17 -0400
Received: by bwz23 with SMTP id 23so2687004bwz.26
	for <grub-devel@gnu.org>; Mon, 12 Apr 2010 11:26:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:received:message-id
	:subject:to:content-type:content-transfer-encoding;
	bh=Za6wyY0R2n1oAAhZPGbEw9mcR6B3oId2gUpbDDolu48=;
	b=urTIQ8xHcXKyd5tHznat1UNSYvfiMdvMr8xFVb2T10l8QkZVpAnBbqZe45qEtCtI8d
	No5WPA4O4fdj2f2Ziu8crWF5b82opptQJGJWY6C4d02501sAWva5cbNELXihEwE5GCuo
	GWKe8bZ92XvEPx0e9gC6z8NL4hTJ9KeCkWM/U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=DAuevdc8tM+q0x8ZyiKJHObc+sLgiof/l7VoNWHdAVYV+08YSJfxckPMCDzS6GZNdk
	a/jwEKJ/k+L/8RyF9y62w5fsg5kGoGxctelNUXQUqECjZ0KZpj5v0HeBNy3Ngk0lFr4I
	DRelrq3FZpNmLDpO+jv4L6iYkwX0mbOX0b6P8=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.182.198 with HTTP; Mon, 12 Apr 2010 11:25:56 -0700 (PDT)
In-Reply-To: <4BC35898.3090005@gmail.com>
References: <1267019540.8797.9.camel@EK> <4BB65231.10205@gmail.com> 
	<1270446606.2581.41.camel@EK> <4BBF69BF.1060105@gmail.com> 
	<20100409125638.7fd2bd84@svelte> <4BC2CC6C.9050205@gmail.com> 
	<20100412072409.4d09d67d@svelte>
	<dc9540d12e6d0a8171704ef175237f6c@webmail.rootnode.net> 
	<p2pa5d587fb1004121024x6dc23bbva67922fe73d7ce09@mail.gmail.com> 
	<4BC35898.3090005@gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Mon, 12 Apr 2010 20:25:56 +0200
X-Google-Sender-Auth: 9e4f0ba0849d9611
Received: by 10.239.162.210 with SMTP id m18mr352333hbd.189.1271096776110; 
	Mon, 12 Apr 2010 11:26:16 -0700 (PDT)
Message-ID: <u2ga5d587fb1004121125g99cafa82o5fe5e92265afe26d@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Font antialiasing v2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 12 Apr 2010 18:28:26 -0000

2010/4/12 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>
>> You can also buffer the block offsets so that you can seek in the part
>> of the file you have seen already.
>>
>>
> Decompressor is stateful so you'll need to save the sate as well which
> may eat more RAM than decompressing the whole uncompressed file. It also
> doesn't solve the issue of retrieving e.g. the last character from
> compressed file without retrieving all preceding ones

No, the compressed blocks should be separate. Otherwise they would not
be blocks. There is stuff like bzip2recover which would not work
otherwise.

And yes, reading the last character from a file is not solved by this
but you want ascii characters first and those are at the start so the
perceived startup time should be shorter.

Thanks

Michal


