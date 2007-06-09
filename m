Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HvGSD-0008G1-Ly
	for mharc-grub-devel@gnu.org; Mon, 04 Jun 2007 13:34:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HvGSA-0008AL-Uk
	for grub-devel@gnu.org; Mon, 04 Jun 2007 13:34:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HvGS9-00087R-Pu
	for grub-devel@gnu.org; Mon, 04 Jun 2007 13:34:50 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HvGS9-00087B-LT
	for grub-devel@gnu.org; Mon, 04 Jun 2007 13:34:49 -0400
Received: from 245.red-80-24-127.staticip.rima-tde.net ([80.24.127.245]
	helo=manazas.ensanjose.net) by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <adrian15@raulete.net>) id 1HvGS8-0006eK-Sp
	for grub-devel@gnu.org; Mon, 04 Jun 2007 13:34:49 -0400
Received: from localhost (manazas.ensanjose.net [127.0.0.1])
	by manazas.ensanjose.net (Postfix) with ESMTP id 9D8CCD444D
	for <grub-devel@gnu.org>; Mon,  4 Jun 2007 19:34:44 +0200 (CEST)
Received: from manazas.ensanjose.net ([127.0.0.1])
	by localhost (manazas.ensanjose.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 12865-09 for <grub-devel@gnu.org>;
	Mon, 4 Jun 2007 19:34:44 +0200 (CEST)
Received: from [192.168.1.5] (47.Red-83-34-17.dynamicIP.rima-tde.net
	[83.34.17.47])
	by manazas.ensanjose.net (Postfix) with ESMTP id 1B2FFD32AE
	for <grub-devel@gnu.org>; Mon,  4 Jun 2007 19:34:43 +0200 (CEST)
Message-ID: <466A5811.6060303@raulete.net>
Date: Sat, 09 Jun 2007 09:34:41 +0200
From: adrian15 <adrian15@raulete.net>
User-Agent: Mozilla Thunderbird 1.0.7 (Windows/20050923)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-kernel: Linux 2.4-2.6
Subject: grub2 common argument parser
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
X-List-Received-Date: Mon, 04 Jun 2007 17:34:51 -0000

	I have an idea that I am not able to implement in bash because I have
no time. It consists about an xml file that has all the arguments of a
command and how they should be (a file, a device, an string), if an
argument is compulsory or not, if two arguments are incompatible.
	This xml file can be read by a GUI program that can present you a GUI
to any of your console programs. Like if it was an interactive 'man'.
Each option has its explanation and you can fill the empty boxes.
	And the next step is that the man files instead of being man files
would be these xml files.

	Well one thing more or less equivalent that could be done in grub2 is a
"grub2 common argument parser".

	I think it can be done because most of the argument types are the same
ones: FILE, ENVVAR, MODULE, TERM, EXPRESSION, DEVICENME, PATTERN.

	Why we should let every command parse its own arguments when we could
have a common argument parser.

	The idea is the following one:

	When you define a command argument by the means of options...

	static const struct grub_arg_option options[] =
   {
     {"file", 'f', 0, "search devices by a file (default)", 0, 0},
     {"label", 'l', 0, "search devices by a filesystem label", 0, 0},
     {"set", 's', GRUB_ARG_OPTION_OPTIONAL, "set a variable to the first
device found", "VAR", ARG_TYPE_STRING},
     {0, 0, 0, 0, 0, 0}
   };

Hey... there's something about it on the search.c code but it is not
complete. It seems that the 3rd filed is what I need and maybe the last one.

Hey it seems that this is already in the TODO list.

  (normal/arg.c)
	    case ARG_TYPE_DEVICE:
	    case ARG_TYPE_DIR:
	    case ARG_TYPE_FILE:
	    case ARG_TYPE_PATHNAME:
	      /* XXX: Not implemented.  */


That's a good and bad piece of news. That means that I will have to
reimplement the test -e command in a future in order to take advantage
of this implementation.

The ARG_TYPE_FILE check is only trying to open it with grub_file_open ()
or maybe the grub_file_stat ... hummm... someone on the mailing list
adviced me to use this second one but I do not find it.

It seems for me that the filesystem modules or drivers do only have
these commands:

     .name = "ext2",
     .dir = grub_ext2_dir,
     .open = grub_ext2_open,
     .read = grub_ext2_read,
     .close = grub_ext2_close,
     .label = grub_ext2_label,
     .next = 0


A question for marco_g
==========================

This .next is for file iteration inside a folder, maybe?

And another question for everybody... do we need to implement a
grub_file_stat function or not?

adrian15



