Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EaIdt-0000BL-6W
	for mharc-grub-devel@gnu.org; Thu, 10 Nov 2005 15:03:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EaIdr-0000Ay-Ee
	for grub-devel@gnu.org; Thu, 10 Nov 2005 15:03:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EaIdq-0000Al-P5
	for grub-devel@gnu.org; Thu, 10 Nov 2005 15:03:27 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EaIdq-0000Ai-DG
	for grub-devel@gnu.org; Thu, 10 Nov 2005 15:03:26 -0500
Received: from [70.85.101.37] (helo=lax.l-calh-stingco.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EaIdq-0002OE-04
	for grub-devel@gnu.org; Thu, 10 Nov 2005 15:03:26 -0500
Received: from h54.c17.b96.tor.eicat.ca ([66.96.17.54] helo=[192.168.0.105])
	by lax.l-calh-stingco.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.52) id 1EaIdn-0006K1-FA
	for grub-devel@gnu.org; Thu, 10 Nov 2005 14:03:23 -0600
Mime-Version: 1.0 (Apple Message framework v746.2)
Content-Transfer-Encoding: 7bit
Message-Id: <E3085441-4E5C-46EC-A21C-6030862550E8@brucemaudesign.com>
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
To: grub-devel@gnu.org
From: Mark Guertin <guertin@brucemaudesign.com>
Date: Thu, 10 Nov 2005 15:03:25 -0500
X-Mailer: Apple Mail (2.746.2)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - lax.l-calh-stingco.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [0 0] / [47 12]
X-AntiAbuse: Sender Address Domain - brucemaudesign.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
Subject: grub2 ppc test compile problem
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
X-List-Received-Date: Thu, 10 Nov 2005 20:03:28 -0000

Not sure if this is a grub or distro problem (is pre-release of YDL  
4.1).  I haven't had time to look at this closely yet, but told  
Hollis I would post the info so here goes:

This is where it seems to choke out:

if (grub_script_lexer_done)
     return 0;

If anything else is useful please let me know (CC me as I'm not  
subbed to this list yet).

Mark

<snip>
gcc -Inormal -I../normal -I. -Iinclude -I../include -Wall -W - 
DGRUB_DATADIR=\"/usr/local/share/grub/powerpc-ieee1275\" -g -O2 - 
DGRUB_UTIL=1  -c -o grub_emu-normal_lexer.o ../normal/lexer.c
../normal/lexer.c: In function `grub_script_yylex':
../normal/lexer.c:89: error: called object is not a function
../normal/lexer.c:90: error: syntax error before "return"
../normal/lexer.c:92: error: called object is not a function
../normal/lexer.c:93: error: syntax error before '{' token
../normal/lexer.c:84: warning: unused variable `newstate'
../normal/lexer.c:85: warning: unused variable `use'
../normal/lexer.c:86: warning: unused variable `buffer'
../normal/lexer.c:87: warning: unused variable `bp'
../normal/lexer.c: At top level:
../normal/lexer.c:105: error: syntax error before string constant
../normal/lexer.c:105: warning: type defaults to `int' in declaration  
of `grub_real_dprintf'
../normal/lexer.c:105: error: conflicting types for `grub_real_dprintf'
../include/grub/misc.h:67: error: previous declaration of  
`grub_real_dprintf'
../normal/lexer.c:105: warning: data definition has no type or  
storage class
../normal/lexer.c:106: error: syntax error before numeric constant
../normal/lexer.c:112: warning: type defaults to `int' in declaration  
of `newscript'
../normal/lexer.c:112: error: conflicting types for `newscript'
../normal/lexer.c:55: error: previous declaration of `newscript'
../normal/lexer.c:112: warning: data definition has no type or  
storage class
../normal/lexer.c:113: warning: type defaults to `int' in declaration  
of `grub_script_lexer_done'
../normal/lexer.c:113: error: redefinition of `grub_script_lexer_done'
../normal/lexer.c:29: error: `grub_script_lexer_done' previously  
defined here
../normal/lexer.c:113: warning: data definition has no type or  
storage class
../normal/lexer.c:114: error: syntax error before string constant
../normal/lexer.c:114: warning: type defaults to `int' in declaration  
of `grub_real_dprintf'
../normal/lexer.c:114: warning: data definition has no type or  
storage class
../normal/lexer.c:115: error: syntax error before "return"
../normal/lexer.c:119: warning: type defaults to `int' in declaration  
of `newstate'
../normal/lexer.c:119: error: `use' undeclared here (not in a function)
../normal/lexer.c:119: error: initializer element is not constant
../normal/lexer.c:119: warning: data definition has no type or  
storage class
../normal/lexer.c:122: error: syntax error before numeric constant
../normal/lexer.c:141: warning: type defaults to `int' in declaration  
of `grub_script_lexer_state'
../normal/lexer.c:141: error: conflicting types for  
`grub_script_lexer_state'
../normal/lexer.c:28: error: previous declaration of  
`grub_script_lexer_state'
../normal/lexer.c:141: warning: data definition has no type or  
storage class
../normal/lexer.c:142: error: syntax error before '++' token
../normal/lexer.c:144: error: syntax error before string constant
../normal/lexer.c:144: warning: type defaults to `int' in declaration  
of `grub_real_dprintf'
../normal/lexer.c:144: warning: data definition has no type or  
storage class
../normal/lexer.c:145: error: syntax error before "return"
../normal/lexer.c:156: warning: type defaults to `int' in declaration  
of `buffer'
../normal/lexer.c:156: warning: initialization makes integer from  
pointer without a cast
../normal/lexer.c:156: error: initializer element is not constant
../normal/lexer.c:156: warning: data definition has no type or  
storage class
../normal/lexer.c:157: error: syntax error before numeric constant
../normal/lexer.c:160: warning: type defaults to `int' in declaration  
of `bp'
../normal/lexer.c:160: error: initializer element is not constant
../normal/lexer.c:160: warning: data definition has no type or  
storage class
../normal/lexer.c:163: error: syntax error before numeric constant
../normal/lexer.c:191: error: syntax error before '++' token
../normal/lexer.c:196: warning: type defaults to `int' in declaration  
of `grub_script_lexer_state'
../normal/lexer.c:196: error: initializer element is not constant
../normal/lexer.c:196: warning: data definition has no type or  
storage class
../normal/lexer.c:197: error: syntax error before '++' token
../normal/lexer.c:201: warning: type defaults to `int' in declaration  
of `bp'
../normal/lexer.c:201: error: conflicting types for `bp'
../normal/lexer.c:160: error: previous declaration of `bp'
../normal/lexer.c:201: warning: data definition has no type or  
storage class
../normal/lexer.c:202: error: syntax error before string constant
../normal/lexer.c:202: warning: type defaults to `int' in declaration  
of `grub_real_dprintf'
../normal/lexer.c:202: warning: data definition has no type or  
storage class
../normal/lexer.c:203: error: syntax error before '.' token
../normal/lexer.c:229: warning: type defaults to `int' in declaration  
of `bp'
../normal/lexer.c:229: error: conflicting types for `bp'
../normal/lexer.c:201: error: previous declaration of `bp'
../normal/lexer.c:229: warning: data definition has no type or  
storage class
../normal/lexer.c:232: error: syntax error before numeric constant
../normal/lexer.c:244: warning: type defaults to `int' in declaration  
of `grub_script_lexer_state'
../normal/lexer.c:244: error: redefinition of `grub_script_lexer_state'
../normal/lexer.c:196: error: `grub_script_lexer_state' previously  
defined here
../normal/lexer.c:244: error: initializer element is not constant
../normal/lexer.c:244: warning: data definition has no type or  
storage class
../normal/lexer.c:245: error: syntax error before "break"
../normal/lexer.c:251: warning: type defaults to `int' in declaration  
of `grub_script_lexer_state'
../normal/lexer.c:251: error: redefinition of `grub_script_lexer_state'
../normal/lexer.c:244: error: `grub_script_lexer_state' previously  
defined here
../normal/lexer.c:251: error: initializer element is not constant
../normal/lexer.c:251: warning: data definition has no type or  
storage class
../normal/lexer.c:252: error: syntax error before '}' token
../normal/lexer.c:254: warning: type defaults to `int' in declaration  
of `bp'
../normal/lexer.c:254: error: conflicting types for `bp'
../normal/lexer.c:229: error: previous declaration of `bp'
../normal/lexer.c:254: warning: data definition has no type or  
storage class
../normal/lexer.c:255: warning: type defaults to `int' in declaration  
of `grub_script_lexer_state'
../normal/lexer.c:255: error: redefinition of `grub_script_lexer_state'
../normal/lexer.c:251: error: `grub_script_lexer_state' previously  
defined here
../normal/lexer.c:255: error: initializer element is not constant
../normal/lexer.c:255: warning: data definition has no type or  
storage class
../normal/lexer.c:256: error: syntax error before '.' token
../normal/lexer.c:257: error: syntax error before string constant
../normal/lexer.c:257: warning: type defaults to `int' in declaration  
of `grub_real_dprintf'
../normal/lexer.c:257: warning: data definition has no type or  
storage class
../normal/lexer.c:259: error: syntax error before "return"
../normal/lexer.c:34: warning: `check_varstate' defined but not used
../normal/lexer.c:45: warning: `check_textstate' defined but not used
make: *** [grub_emu-normal_lexer.o] Error 1



