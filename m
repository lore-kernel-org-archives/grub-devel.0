Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OeErH-00061D-Kn
	for mharc-grub-devel@gnu.org; Wed, 28 Jul 2010 18:12:15 -0400
Received: from [140.186.70.92] (port=39451 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OeErE-00060H-0K
	for grub-devel@gnu.org; Wed, 28 Jul 2010 18:12:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1OeErC-0000Xw-Fk
	for grub-devel@gnu.org; Wed, 28 Jul 2010 18:12:11 -0400
Received: from solo.fdn.fr ([80.67.169.19]:60627)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1OeErC-0000Xi-5W
	for grub-devel@gnu.org; Wed, 28 Jul 2010 18:12:10 -0400
Received: from const.ipv6 (youpi.is-a-geek.org [80.67.176.89])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by solo.fdn.fr (Postfix) with ESMTPS id 10FF52547AC;
	Thu, 29 Jul 2010 00:12:07 +0200 (CEST)
Received: from samy by const.ipv6 with local (Exim 4.72)
	(envelope-from <samuel.thibault@ens-lyon.org>)
	id 1OeEr8-0003PC-U0; Thu, 29 Jul 2010 00:12:06 +0200
Date: Thu, 29 Jul 2010 00:12:06 +0200
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: "Informal discussion between users and developers of BRLTTY."
	<brltty@mielke.cc>, 
	Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20100728221206.GI5863@const.famille.thibault.fr>
Mail-Followup-To: "Informal discussion between users and developers of
	BRLTTY." <brltty@mielke.cc>, 
	Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, 
	The development of GRUB 2 <grub-devel@gnu.org>
References: <4C4774BF.9060009@gmail.com> <87iq3zqqkl.fsf@x4.delysid.org>
	<20100728205820.GC5863@const.famille.thibault.fr>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="BXVAT5kNtrzKuDFl"
Content-Disposition: inline
In-Reply-To: <20100728205820.GC5863@const.famille.thibault.fr>
User-Agent: Mutt/1.5.12-2006-07-14
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Re: [RFC] GRUB2 and braille support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 28 Jul 2010 22:12:13 -0000


--BXVAT5kNtrzKuDFl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

For the record, here is attached a list of the external references of
braille drivers (list-brl, filtered out a bit). Apart from standard C
functions, I can see

- timing functions

- bluetooth functions
- serial functions
- usb functions
- io port functions

- dots/character conversion

- logging

- a couple of helpers like isInteger or reallocWrapper which could
  probably be fetched from the brltty source.

- queueing keypresses

Actually, I'm even wondering whether we could just drop support for
braille device keys. Of course, full-fledged support would be great, but
that makes maintainability more difficult.

For the braille translation part, I tried to link together

parse.o file.o queue.o dataarea.o datafile.o ttb_compile.o
ttb_native.ok

and it gave me the second list of symbols (list-ttb).  A couple of them
are probably not needed in this context actually (like mkdir).

Samuel

--BXVAT5kNtrzKuDFl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename=list-brl

                 U accurateDelay
                 U approximateDelay
                 U atoi
                 U bthAwaitInput
                 U bthCloseConnection
                 U bthOpenConnection
                 U bthReadData
                 U bthWriteData
                 U close
                 U convertCharacterToDots
                 U convertDotsToCharacter
                 U difftime
                 U disablePorts
                 U drainBrailleOutput
                 U enablePorts
                 U enqueueCommand
                 U enqueueKeyEvent
                 U __errno_location
                 U free
                 U __fxstat
                 U getConsole
                 U gettimeofday
                 U hasTimedOut
                 U isBluetoothDevice
                 U isInteger
                 U isSerialDevice
                 U isUsbDevice
                 U localtime
                 U logBytes
                 U logCorruptPacket
                 U logDiscardedByte
                 U logDiscardedBytes
                 U logIgnoredByte
                 U logInputPacket
                 U logInputProblem
                 U logOutputPacket
                 U logPartialPacket
                 U LogPrint
                 U logShortPacket
                 U logSystemError
                 U logTruncatedPacket
                 U logUnexpectedPacket
                 U logUnknownPacket
                 U __lxstat
                 U makeOutputTable
                 U malloc
                 U mallocWrapper
                 U memchr
                 U memcmp
                 U memcpy
                 U memmove
                 U memset
                 U message
                 U millisecondsBetween
                 U millisecondsSince
                 U open
                 U portraitNumber
                 U read
                 U readPort1
                 U realloc
                 U reallocWrapper
                 U reverseTranslationTable
                 U seascapeFlag
                 U seascapeNumber
                 U serialAwaitInput
                 U serialCloseDevice
                 U serialDiscardInput
                 U serialDiscardOutput
                 U serialDrainOutput
                 U serialGetCharacterBits
                 U serialOpenDevice
                 U serialReadChunk
                 U serialReadData
                 U serialRestartDevice
                 U serialSetBaud
                 U serialSetFlowControl
                 U serialSetParity
                 U serialTestLineDSR
                 U serialValidateBaud
                 U serialWriteData
                 U snprintf
                 U sprintf
                 U strcmp
                 U strerror
                 U strftime
                 U strlen
                 U strncmp
                 U strpbrk
                 U strrchr
                 U strstr
                 U strtok
                 U textTable
                 U time
                 U touchAnalyzeCells
                 U touchAnalyzePressure
                 U unsupportedDevice
                 U usbAwaitInput
                 U usbCloseChannel
                 U usbControlRead
                 U usbControlWrite
                 U usbDecodeString
                 U usbFindChannel
                 U usbGetProduct
                 U usbHidFillReportDescription
                 U usbHidGetFeature
                 U usbHidGetItems
                 U usbHidGetReport
                 U usbHidSetReport
                 U usbReadEndpoint
                 U usbReapInput
                 U usbSetSerialParameters
                 U usbWriteEndpoint
                 U usleep
                 U validateChoice
                 U validateInteger
                 U validateYesNo
                 U wmemcmp
                 U wmemcpy
                 U wmemset
                 U write
                 U writePort1

--BXVAT5kNtrzKuDFl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename=list-ttb

                 U LogPrint
                 U __errno_location
                 U access
                 U chdir
                 U convertCharToWchar
                 U convertCharsToWchars
                 U convertStringToWchars
                 U fclose
                 U fcntl
                 U feof
                 U ferror
                 U fgets
                 U fileno
                 U fopen
                 U free
                 U getcwd
                 U getenv
                 U gettext
                 U iswspace
                 U logMallocError
                 U logSystemError
                 U malloc
                 U mallocWrapper
                 U memchr
                 U memcmp
                 U memcpy
                 U memset
                 U mkdir
                 U realloc
                 U reallocWrapper
                 U snprintf
                 U stat
                 U strchr
                 U strcmp
                 U strdup
                 U strdupWrapper
                 U strerror
                 U strlen
                 U strncasecmp
                 U strncmp
                 U strrchr
                 U strtod
                 U strtol
                 U towlower
                 U u_charFromName_4_2
                 U vsnprintf
                 U wcschr
                 U wcslen
                 U wmemchr
                 U wmemcmp
                 U wmemcpy

--BXVAT5kNtrzKuDFl--

