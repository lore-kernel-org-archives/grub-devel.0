Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VjbfU-0003XZ-Vp
	for mharc-grub-devel@gnu.org; Thu, 21 Nov 2013 16:20:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51007)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ralf@ramses-pyramidenbau.de>) id 1Vja1Z-0008Lt-N3
	for grub-devel@gnu.org; Thu, 21 Nov 2013 14:34:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ralf@ramses-pyramidenbau.de>) id 1Vja1U-0007Yd-Dm
	for grub-devel@gnu.org; Thu, 21 Nov 2013 14:34:49 -0500
Received: from ramses-pyramidenbau.de ([78.47.114.252]:42011
	helo=mail.ramses-pyramidenbau.de)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ralf@ramses-pyramidenbau.de>) id 1Vja1U-0007YN-4X
	for grub-devel@gnu.org; Thu, 21 Nov 2013 14:34:44 -0500
Received: from [192.168.0.29] (chello062178005054.2.11.vie.surfer.at
	[62.178.5.54])
	(using TLSv1 with cipher ECDHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.ramses-pyramidenbau.de (Postfix) with ESMTPSA id B9BBD61498
	for <grub-devel@gnu.org>; Thu, 21 Nov 2013 20:34:40 +0100 (CET)
Message-ID: <528E6058.9000608@ramses-pyramidenbau.de>
Date: Thu, 21 Nov 2013 20:34:48 +0100
From: Ralf Ramsauer <ralf@ramses-pyramidenbau.de>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Thunderbird/24.1.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Keyfile Support for GRUBs LUKS
References: <528BF7A9.8010702@ramses-pyramidenbau.de>
	<CAEaD8JN-8cmubGMh7Okzry2yJ6yHfG5D1VuUStWqwGpqDt4wKw@mail.gmail.com>
In-Reply-To: <CAEaD8JN-8cmubGMh7Okzry2yJ6yHfG5D1VuUStWqwGpqDt4wKw@mail.gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/alternative;
	boundary="------------030207030605050305010307"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 78.47.114.252
X-Mailman-Approved-At: Thu, 21 Nov 2013 16:20:07 -0500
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
X-List-Received-Date: Thu, 21 Nov 2013 19:34:55 -0000

This is a multi-part message in MIME format.
--------------030207030605050305010307
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On 11/21/13 16:31, Vladimir 'phcoder' Serbinenko wrote:
>
> Why do you need offset and size options? keyfile option should be
> repeteable. The whole array would be passed down and file would be
> opened instead before reading password and concatebated with it unless
> --no-password was specified as well. If you have remaining questions
> feel free to ask here or on IRC.
>
See man 8 cryptsetup:
 /      --keyfile-offset value//
//              Skip value bytes at the beginning of the key file. 
Works with all commands that accepts key files.//
//
//       --keyfile-size, -l value//
//              Read a maximum of value bytes from the key file. 
Default is to read the whole file up to the compiled-in maximum that can
be queried with --help. Supplying more data than the compiled-in maximum
aborts the operation.//
//
//              This option is useful to cut trailing newlines, for
example. If --keyfile-offset is also given, the size count starts after
the offset.  Works with all commands that accepts key files./


> On Nov 20, 2013 12:43 AM, "Ralf Ramsauer"
> <ralf+grub@ramses-pyramidenbau.de
> <mailto:ralf%2Bgrub@ramses-pyramidenbau.de>> wrote:
>
>     Hi,
>
>     yesterday I realised, that GRUB is already supporting LUKS and even
>     simple DSA signature checking.
>
>     I was thinking about the following setup:
>       - fully encrypted harddisk (LUKS) (incl. rootfs).
>       - no bootloader on harddisk
>       - kernel + initrd inside encrypted partition
>       - optionally: signatures of the kernel + initrd
>
>     For "trusted" booting, I thought about an USB stick, that just
>     includes
>     GRUB, a public key for verification and a keyfile for LUKS.
>     Using that setup, no password input would be required during boot. The
>     USB stick can be considered as "trusted environment".
>
>     Unfortunately, GRUB doesn't support keyfile for Luks up to now. As I'm
>     quite familiar with dm-crypt and LUKS I tried to implement the keyfile
>     feature to GRUB.
>     After spending several hours trying to get a deeper insight into the
>     GRUB internas I finally resigned, as I was missing documentation on
>     several things...
>
>     I was very confused about the way how GRUB2 is handling its
>     modules and
>     about the strategies how functions are exactly called.
>     The aim is to implement three additional options to cryptodisk.c resp.
>     luks.c:
>      -k keyfile [e.g. (hd2,msdos3)/mysecretkey]
>      -o keyfile offset [optional, default: 0]
>      -s keyfile size [optional, default: keyfilesize]
>
>     Using LUKS, a keyfile can simply be treated like a passphrase, which
>     basically is already implemented.
>
>     I would appreciate, if perhaps someone of you could help me with
>     this issue.
>
>     Thanks in advance!
>       Ralf
>
>     --
>     Ralf Ramsauer
>
>     PGP: 0x8F10049B
>
>
>     _______________________________________________
>     Grub-devel mailing list
>     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>     https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


-- 
Ralf Ramsauer

PGP: 0x8F10049B


--------------030207030605050305010307
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

<html>
  <head>
    <meta content="text/html; charset=ISO-8859-1"
      http-equiv="Content-Type">
  </head>
  <body text="#000000" bgcolor="#FFFFFF">
    <div class="moz-cite-prefix">On 11/21/13 16:31, Vladimir 'phcoder'
      Serbinenko wrote:<br>
    </div>
    <blockquote
cite="mid:CAEaD8JN-8cmubGMh7Okzry2yJ6yHfG5D1VuUStWqwGpqDt4wKw@mail.gmail.com"
      type="cite">
      <p>Why do you need offset and size options? keyfile option should
        be repeteable. The whole array would be passed down and file
        would be opened instead before reading password and concatebated
        with it unless --no-password was specified as well. If you have
        remaining questions feel free to ask here or on IRC.</p>
    </blockquote>
    See man 8 cryptsetup:<br>
    &nbsp;<i>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; --keyfile-offset value</i><i><br>
    </i><i>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Skip value bytes at the beginning of the key
      file.&nbsp; Works with all commands that accepts key files.</i><i><br>
    </i><i><br>
    </i><i>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; --keyfile-size, -l value</i><i><br>
    </i><i>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Read a maximum of value bytes from the key
      file.&nbsp; Default is to read the whole file up to the compiled-in
      maximum that can be queried with --help. Supplying more data than
      the compiled-in maximum aborts the operation.</i><i><br>
    </i><i><br>
    </i><i>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; This option is useful to cut trailing newlines,
      for example. If --keyfile-offset is also given, the size count
      starts after the offset.&nbsp; Works with all commands that accepts key
      files.</i><br>
    <br>
    <br>
    <blockquote
cite="mid:CAEaD8JN-8cmubGMh7Okzry2yJ6yHfG5D1VuUStWqwGpqDt4wKw@mail.gmail.com"
      type="cite">
      <div class="gmail_quote">On Nov 20, 2013 12:43 AM, "Ralf Ramsauer"
        &lt;<a moz-do-not-send="true"
          href="mailto:ralf%2Bgrub@ramses-pyramidenbau.de">ralf+grub@ramses-pyramidenbau.de</a>&gt;
        wrote:<br type="attribution">
        <blockquote class="gmail_quote" style="margin:0 0 0
          .8ex;border-left:1px #ccc solid;padding-left:1ex">
          Hi,<br>
          <br>
          yesterday I realised, that GRUB is already supporting LUKS and
          even<br>
          simple DSA signature checking.<br>
          <br>
          I was thinking about the following setup:<br>
          &nbsp; - fully encrypted harddisk (LUKS) (incl. rootfs).<br>
          &nbsp; - no bootloader on harddisk<br>
          &nbsp; - kernel + initrd inside encrypted partition<br>
          &nbsp; - optionally: signatures of the kernel + initrd<br>
          <br>
          For "trusted" booting, I thought about an USB stick, that just
          includes<br>
          GRUB, a public key for verification and a keyfile for LUKS.<br>
          Using that setup, no password input would be required during
          boot. The<br>
          USB stick can be considered as "trusted environment".<br>
          <br>
          Unfortunately, GRUB doesn't support keyfile for Luks up to
          now. As I'm<br>
          quite familiar with dm-crypt and LUKS I tried to implement the
          keyfile<br>
          feature to GRUB.<br>
          After spending several hours trying to get a deeper insight
          into the<br>
          GRUB internas I finally resigned, as I was missing
          documentation on<br>
          several things...<br>
          <br>
          I was very confused about the way how GRUB2 is handling its
          modules and<br>
          about the strategies how functions are exactly called.<br>
          The aim is to implement three additional options to
          cryptodisk.c resp.<br>
          luks.c:<br>
          &nbsp;-k keyfile [e.g. (hd2,msdos3)/mysecretkey]<br>
          &nbsp;-o keyfile offset [optional, default: 0]<br>
          &nbsp;-s keyfile size [optional, default: keyfilesize]<br>
          <br>
          Using LUKS, a keyfile can simply be treated like a passphrase,
          which<br>
          basically is already implemented.<br>
          <br>
          I would appreciate, if perhaps someone of you could help me
          with this issue.<br>
          <br>
          Thanks in advance!<br>
          &nbsp; Ralf<br>
          <br>
          --<br>
          Ralf Ramsauer<br>
          <br>
          PGP: 0x8F10049B<br>
          <br>
          <br>
          _______________________________________________<br>
          Grub-devel mailing list<br>
          <a moz-do-not-send="true" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
          <a moz-do-not-send="true"
            href="https://lists.gnu.org/mailman/listinfo/grub-devel"
            target="_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
        </blockquote>
      </div>
      <br>
      <fieldset class="mimeAttachmentHeader"></fieldset>
      <br>
      <pre wrap="">_______________________________________________
Grub-devel mailing list
<a class="moz-txt-link-abbreviated" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a>
<a class="moz-txt-link-freetext" href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a>
</pre>
    </blockquote>
    <br>
    <br>
    <pre class="moz-signature" cols="72">-- 
Ralf Ramsauer

PGP: 0x8F10049B
</pre>
  </body>
</html>

--------------030207030605050305010307--

