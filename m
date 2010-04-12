Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O1Qdl-0005nZ-K6
	for mharc-grub-devel@gnu.org; Mon, 12 Apr 2010 16:53:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O1Qdj-0005m8-PM
	for grub-devel@gnu.org; Mon, 12 Apr 2010 16:53:51 -0400
Received: from [140.186.70.92] (port=36223 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O1Qdi-0005kx-De
	for grub-devel@gnu.org; Mon, 12 Apr 2010 16:53:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1O1Qdg-0004J8-Jq
	for grub-devel@gnu.org; Mon, 12 Apr 2010 16:53:50 -0400
Received: from mail-bw0-f217.google.com ([209.85.218.217]:62387)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1O1Qdg-0004Iz-EU
	for grub-devel@gnu.org; Mon, 12 Apr 2010 16:53:48 -0400
Received: by bwz9 with SMTP id 9so4643874bwz.9
	for <grub-devel@gnu.org>; Mon, 12 Apr 2010 13:53:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:received:message-id
	:subject:to:content-type:content-transfer-encoding;
	bh=Pd9n5J3TWSuQfIUKXx8iBpQz/mHvcQRhXMPwexoPClk=;
	b=BPm1ahyep4j5EiVTV0NX142EL+9fNbCKwNR1DprjkLhYbD48V2XpcTpBe0IItlmHrn
	Z3PdPCHlI87za9/RMIEWPbDoShSt8r7LbI5nJem51r2DpoPh4hHJJdXXqFA7FF8QVtDL
	dR/yUJdoZ5fs2/R9VwJ50H2cPp+t82ix0Dx8Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=q5Fx+eF/AcO60Z8dG+p86mf/HX0PykHmghmYaXOoim2XDc60szvXNiiNOndPMd+gwo
	aioQlNqyuBNE0BX140aM3FxzTWk8pWZ5vpN335e1jC9vxkzvxsFHxSXp3udvdCuhmOEW
	9A9+81dbj+DZUNqvl6o/AFzw0U42Ox4101dKg=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.204.51.144 with HTTP; Mon, 12 Apr 2010 13:53:27 -0700 (PDT)
In-Reply-To: <201004122013.57030.szymon@janc.net.pl>
References: <1267019540.8797.9.camel@EK>
	<p2pa5d587fb1004121024x6dc23bbva67922fe73d7ce09@mail.gmail.com>
	<4BC35898.3090005@gmail.com> <201004122013.57030.szymon@janc.net.pl>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Mon, 12 Apr 2010 22:53:27 +0200
X-Google-Sender-Auth: d3305de147b8864c
Received: by 10.204.9.6 with SMTP id j6mr5652545bkj.37.1271105627188; Mon, 12 
	Apr 2010 13:53:47 -0700 (PDT)
Message-ID: <s2wa5d587fb1004121353t42e2f83bod3be644442a8d04d@mail.gmail.com>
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
X-List-Received-Date: Mon, 12 Apr 2010 20:53:52 -0000

On 12 April 2010 20:13, Szymon Janc <szymon@janc.net.pl> wrote:
> Dnia poniedzia=C5=82ek 12 kwiecie=C5=84 2010 o 19:30:00 Vladimir '=CF=86-=
coder/phcoder'
> Serbinenko napisa=C5=82(a):
>> > You can also buffer the block offsets so that you can seek in the part
>> > of the file you have seen already.
>>
>> Decompressor is stateful so you'll need to save the sate as well which
>> may eat more RAM than decompressing the whole uncompressed file. It also
>> doesn't solve the issue of retrieving e.g. the last character from
>> compressed file without retrieving all preceding ones
>
> I think that Michal was refering to cache already read blocks metadata (w=
hich
> is not a bad idea if file is often seek back and forward).

I am not sure we are talking about the same thing here.

Most compression formats don't compress the whole file, they compress
only fixed sized parts of the file =3D blocks. This is because there is
a fixed limit on the dictionary size and other technical reasons. The
other reason is that if you have a tar archive or something like that
it looks differently in different places so applying blanket
compression to the whole thing might not be that much of a win anyway.

So you could seek in the file if you knew where these blocks start but
they are different size after compression and  it is not required to
store an index in the compressed file (and probably is not in most) as
the next block simply starts after the previous one and you know the
previous block ended when you finish decompressing it. However, there
is no reason to throw away the information once you obtain it by
decompressing some blocks.

I guess there is no more metadata to be gained at this level but you
could mean other blocks at some other level.

Thanks

Michal


